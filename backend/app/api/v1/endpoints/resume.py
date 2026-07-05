import os
import logging
import json
from fastapi import APIRouter, HTTPException, UploadFile, File, Request
from pydantic import BaseModel
import google.generativeai as genai
from app.core.config import settings
from app.core.limiter import limiter
import fitz  # PyMuPDF

logger = logging.getLogger(__name__)
router = APIRouter()

# Configure Gemini AI - Explicitly using the provided working API key
WORKING_API_KEY = settings.GOOGLE_AI_API_KEY
genai.configure(api_key=WORKING_API_KEY)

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
    Analyze a resume PDF using Gemini AI and return ATS score and feedback.
    """
    if not WORKING_API_KEY:
        raise HTTPException(status_code=500, detail="AI service is not configured.")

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

        # Analyze with Gemini
        model = genai.GenerativeModel('gemini-1.5-pro')
        
        prompt = f"""
        You are an expert ATS (Applicant Tracking System) and Career Coach.
        Analyze the following resume text and provide structured feedback.
        
        Resume Text:
        {text}
        
        Respond ONLY with a JSON object in exactly this format:
        {{
            "ats_score": 0-100 integer,
            "grammar_suggestions": ["suggestion 1", "suggestion 2"],
            "missing_skills": ["skill 1", "skill 2"],
            "career_suggestions": ["suggestion 1", "suggestion 2"],
            "strengths": ["strength 1", "strength 2"],
            "feedback_summary": "A short overall summary of the resume."
        }}
        """
        
        response = model.generate_content(prompt)
        
        # Parse JSON response
        try:
            # Strip markdown code blocks if present
            raw_text = response.text.replace("```json", "").replace("```", "").strip()
            result = json.loads(raw_text)
            return ResumeAnalysisResult(**result)
        except Exception as json_err:
            logger.error(f"Failed to parse JSON from Gemini: {response.text}")
            raise HTTPException(status_code=500, detail="AI returned invalid format.")
            
    except HTTPException:
        raise
    except Exception as e:
        logger.error(f"Resume Analysis Error: {str(e)}")
        raise HTTPException(status_code=500, detail="Failed to analyze resume.")
