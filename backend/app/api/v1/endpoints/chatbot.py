import os
import logging
from fastapi import APIRouter, HTTPException, Request
from pydantic import BaseModel
from typing import List, Optional
from fastapi.responses import StreamingResponse
import google.generativeai as genai
from app.core.config import settings
from app.core.limiter import limiter

logger = logging.getLogger(__name__)
router = APIRouter()

# Configure Gemini AI
if settings.GOOGLE_AI_API_KEY:
    genai.configure(api_key=settings.GOOGLE_AI_API_KEY)
else:
    logger.warning("GOOGLE_AI_API_KEY is not set. Chatbot will fail.")

class ChatMessage(BaseModel):
    role: str
    content: str

class ChatRequest(BaseModel):
    messages: List[ChatMessage]
    context: Optional[str] = None

@router.post("/")
@limiter.limit("20/minute")
async def chat_with_mentor(request: Request, body: ChatRequest):
    """
    Interact with the Gemini-powered Career Mentor AI.
    Streams the response back to the client.
    """
    if not settings.GOOGLE_AI_API_KEY:
        raise HTTPException(status_code=500, detail="AI service is not configured.")

    try:
        model = genai.GenerativeModel(settings.GOOGLE_AI_MODEL or 'gemini-1.5-pro')
        
        # Convert messages to Gemini format
        history = []
        for msg in body.messages[:-1]:
            role = "user" if msg.role == "user" else "model"
            history.append({"role": role, "parts": [msg.content]})
            
        chat = model.start_chat(history=history)
        latest_message = body.messages[-1].content
        
        if body.context:
            latest_message = f"System Context: {body.context}\n\nUser: {latest_message}"
            
        response = chat.send_message(latest_message, stream=True)
        
        async def generate():
            for chunk in response:
                if chunk.text:
                    yield chunk.text

        return StreamingResponse(generate(), media_type="text/plain")
        
    except Exception as e:
        logger.error(f"Gemini API Error: {str(e)}")
        raise HTTPException(status_code=500, detail="Failed to communicate with AI mentor.")
