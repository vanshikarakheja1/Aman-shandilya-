import logging
from fastapi import APIRouter, HTTPException, Request
from pydantic import BaseModel
from typing import List, Optional
from fastapi.responses import StreamingResponse
from groq import Groq
from app.core.config import settings
from app.core.limiter import limiter

logger = logging.getLogger(__name__)
router = APIRouter()

# Configure Groq AI client
GROQ_API_KEY = settings.GROQ_API_KEY
groq_client = Groq(api_key=GROQ_API_KEY) if GROQ_API_KEY else None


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
    Interact with the Groq-powered Career Mentor AI.
    Streams the response back to the client.
    """
    if not groq_client:
        raise HTTPException(status_code=500, detail="AI service is not configured. Please set GROQ_API_KEY.")

    try:
        # Build messages list for Groq
        messages = [
            {
                "role": "system",
                "content": (
                    body.context
                    if body.context
                    else (
                        "You are a helpful and knowledgeable Career Mentor AI for Indian students. "
                        "Provide clear, actionable career guidance, skill recommendations, and motivation."
                    )
                ),
            }
        ]

        for msg in body.messages:
            role = "user" if msg.role == "user" else "assistant"
            messages.append({"role": role, "content": msg.content})

        # Stream response from Groq
        stream = groq_client.chat.completions.create(
            model=settings.GROQ_MODEL or "llama-3.1-8b-instant",
            messages=messages,
            stream=True,
            max_tokens=1024,
            temperature=0.7,
        )

        async def generate():
            for chunk in stream:
                delta = chunk.choices[0].delta
                if delta and delta.content:
                    yield delta.content

        return StreamingResponse(generate(), media_type="text/plain")

    except Exception as e:
        logger.error(f"Groq API Error: {str(e)}")
        raise HTTPException(status_code=500, detail="Failed to communicate with AI mentor.")
