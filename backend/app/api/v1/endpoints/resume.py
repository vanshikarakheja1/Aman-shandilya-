import logging
import json
import re
from fastapi import APIRouter, HTTPException, UploadFile, File, Request
from pydantic import BaseModel
from groq import Groq
from app.core.config import settings
from app.core.limiter import limiter
import fitz  # PyMuPDF

logger = logging.getLogger(__name__)
router = APIRouter()

# Configure Groq AI client
GROQ_API_KEY = settings.GROQ_API_KEY
groq_client = Groq(api_key=GROQ_API_KEY) if GROQ_API_KEY else None


class ResumeAnalysisResult(BaseModel):
    ats_score: int
    grammar_suggestions: list[str]
    missing_skills: list[str]
    career_suggestions: list[str]
    strengths: list[str]
    feedback_summary: str


def extract_json(raw: str) -> dict:
    """Robustly extract JSON from LLM response, handling markdown fences."""
    # Strip markdown code fences
    cleaned = re.sub(r"```(?:json)?", "", raw).replace("```", "").strip()
    # Try direct parse first
    try:
        return json.loads(cleaned)
    except json.JSONDecodeError:
        pass
    # Try to find JSON object inside text
    match = re.search(r"\{[\s\S]*\}", cleaned)
    if match:
        return json.loads(match.group())
    raise ValueError(f"No valid JSON found in response: {cleaned[:200]}")


def extract_text_from_pdf(content: bytes) -> str:
    """Extract text from PDF bytes. Returns empty string for image-based PDFs."""
    try:
        pdf_document = fitz.open(stream=content, filetype="pdf")
        text = ""
        for page_num in range(len(pdf_document)):
            page = pdf_document.load_page(page_num)
            text += page.get_text()
        pdf_document.close()
        return text.strip()
    except Exception as e:
        logger.warning(f"PyMuPDF text extraction warning: {e}")
        return ""


def get_pdf_metadata(content: bytes) -> dict:
    """Extract PDF metadata for image-based PDFs."""
    try:
        pdf_document = fitz.open(stream=content, filetype="pdf")
        meta = pdf_document.metadata or {}
        page_count = len(pdf_document)
        pdf_document.close()
        return {"page_count": page_count, "metadata": meta}
    except Exception:
        return {"page_count": 0, "metadata": {}}


@router.post("/analyze", response_model=ResumeAnalysisResult)
@limiter.limit("10/minute")
async def analyze_resume(request: Request, file: UploadFile = File(...)):
    """
    Analyze a resume PDF using Groq AI and return ATS score and feedback.
    Handles both text-based and image/scanned PDFs gracefully.
    """
    if not groq_client:
        raise HTTPException(
            status_code=500,
            detail="AI service is not configured. Please set GROQ_API_KEY in backend/.env"
        )

    # Accept PDF files — check by content type OR filename extension
    filename = (file.filename or "").lower()
    content_type = (file.content_type or "").lower()
    is_pdf = filename.endswith(".pdf") or "pdf" in content_type

    if not is_pdf:
        raise HTTPException(
            status_code=400,
            detail=f"Only PDF files are supported. Received: '{file.filename}' (type: {file.content_type})"
        )

    try:
        content = await file.read()

        if len(content) == 0:
            raise HTTPException(status_code=400, detail="Uploaded file is empty.")

        # Try to extract text
        text = extract_text_from_pdf(content)

        if text:
            # Standard text-based PDF
            prompt = f"""You are an expert ATS (Applicant Tracking System) and Career Coach.
Analyze the following resume text and provide structured feedback.

Resume Text:
{text[:4000]}

Respond ONLY with a valid JSON object in exactly this format (no markdown, no explanation):
{{
    "ats_score": <integer 0-100>,
    "grammar_suggestions": ["suggestion 1", "suggestion 2"],
    "missing_skills": ["skill 1", "skill 2"],
    "career_suggestions": ["suggestion 1", "suggestion 2"],
    "strengths": ["strength 1", "strength 2"],
    "feedback_summary": "A short overall summary of the resume."
}}"""
        else:
            # Image-based / scanned PDF — cannot extract text directly
            meta = get_pdf_metadata(content)
            page_count = meta.get("page_count", 0)
            pdf_meta = meta.get("metadata", {})
            title = pdf_meta.get("title", "") or file.filename or "Unknown"

            logger.info(f"Image-based PDF detected: {file.filename}, pages={page_count}")

            prompt = f"""You are an expert ATS (Applicant Tracking System) and Career Coach.
The uploaded PDF appears to be a scanned or image-based document — no text could be extracted directly.

File name: {file.filename}
Document title (from metadata): {title}
Number of pages: {page_count}

Since this is a scanned document, provide general guidance on:
1. What ATS systems expect
2. Common issues with scanned/image resumes
3. How to improve the resume for better ATS compatibility

Respond ONLY with a valid JSON object in exactly this format (no markdown, no explanation):
{{
    "ats_score": <integer 0-30>,
    "grammar_suggestions": ["The PDF appears to be scanned/image-based. ATS systems cannot read image-based resumes.", "Convert this document to a text-based PDF using a word processor like MS Word or Google Docs."],
    "missing_skills": ["Text-based content (currently unreadable by ATS)", "Proper resume formatting with selectable text"],
    "career_suggestions": ["Recreate this resume as a text-based PDF for better ATS compatibility", "Use resume templates from Google Docs or Microsoft Word", "Ensure all text is typed, not scanned"],
    "strengths": ["Document submitted for review", "Shows initiative in seeking career guidance"],
    "feedback_summary": "This PDF appears to be a scanned or image-based document. ATS systems cannot parse image-based resumes — all text appears as a picture rather than selectable characters. Please recreate your resume using a word processor and export as a text-based PDF for proper ATS scanning."
}}"""

        response = groq_client.chat.completions.create(
            model=settings.GROQ_MODEL or "llama-3.1-8b-instant",
            messages=[
                {
                    "role": "system",
                    "content": "You are an expert resume analyst. Always respond with valid JSON only. No markdown fences, no extra explanation."
                },
                {"role": "user", "content": prompt},
            ],
            max_tokens=1024,
            temperature=0.3,
        )

        raw_text = response.choices[0].message.content or ""
        logger.debug(f"Groq raw response: {raw_text[:300]}")

        try:
            result = extract_json(raw_text)
            # Ensure ats_score is an int within bounds
            result["ats_score"] = max(0, min(100, int(result.get("ats_score", 0))))
            return ResumeAnalysisResult(**result)
        except Exception as json_err:
            logger.error(f"Failed to parse JSON from Groq. Raw: {raw_text[:500]}")
            raise HTTPException(status_code=500, detail=f"AI returned invalid format. Please try again.")

    except HTTPException:
        raise
    except Exception as e:
        logger.error(f"Resume Analysis Error: {str(e)}", exc_info=True)
        raise HTTPException(status_code=500, detail=f"Failed to analyze resume: {str(e)}")
