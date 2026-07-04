from fastapi import APIRouter
from app.api.v1.endpoints import chatbot, resume

api_router = APIRouter()

api_router.include_router(chatbot.router, prefix="/chat", tags=["Chatbot"])
api_router.include_router(resume.router, prefix="/resume", tags=["Resume Analyzer"])
