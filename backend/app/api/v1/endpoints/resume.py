import logging
import json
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


@router.post("/analyze", response_model=ResumeAnalysisResult)
@limiter.limit("10/minute")
async def analyze_resume(request: Request, file: UploadFile = File(...)):
    """
    Analyze a resume PDF using Groq AI and return ATS score and feedback.
    """
    if not groq_client:
        raise HTTPException(status_code=500, detail="AI service is not configured. Please set GROQ_API_KEY.")

    if not file.filename.endswith(".pdf"):
        raise HTTPException(status_code=400, detail="Only PDF files are supported.")

    try:
        # Read PDF content
        content = await file.read()
        pdf_document = fitz.open(stream=content, filetype="pdf")
        text = ""
        for page_num in range(len(pdf_document)):
            page = pdf_document.load_page(page_num)
            text += page.get_text()

        if not text.strip():
            raise HTTPException(status_code=400, detail="Could not extract text from PDF.")

        # Analyze with Groq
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

        response = groq_client.chat.completions.create(
            model=settings.GROQ_MODEL or "llama-3.1-8b-instant",
            messages=[
                {"role": "system", "content": "You are an expert resume analyst. Always respond with valid JSON only."},
                {"role": "user", "content": prompt},
            ],
            max_tokens=1024,
            temperature=0.3,
        )

        raw_text = response.choices[0].message.content or ""

        # Parse JSON response
        try:
            # Strip markdown code blocks if present
            raw_text = raw_text.replace("```json", "").replace("```", "").strip()
            result = json.loads(raw_text)
            return ResumeAnalysisResult(**result)
        except Exception as json_err:
            logger.error(f"Failed to parse JSON from Groq: {raw_text}")
            raise HTTPException(status_code=500, detail="AI returned invalid format.")

    except HTTPException:
        raise
    except Exception as e:
        logger.error(f"Resume Analysis Error: {str(e)}")
        raise HTTPException(status_code=500, detail="Failed to analyze resume.")
