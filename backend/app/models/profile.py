"""
Extended user profile model.
"""
import uuid
from datetime import datetime
from typing import Optional

from sqlalchemy import String, Text, DateTime, ForeignKey, JSON, Integer, func
from sqlalchemy.orm import Mapped, mapped_column, relationship
from sqlalchemy.dialects.postgresql import UUID

from app.core.database import Base


class Profile(Base):
    __tablename__ = "profiles"

    id: Mapped[str] = mapped_column(
        UUID(as_uuid=False), primary_key=True, default=lambda: str(uuid.uuid4())
    )
    user_id: Mapped[str] = mapped_column(
        UUID(as_uuid=False), ForeignKey("users.id", ondelete="CASCADE"), nullable=False, unique=True
    )

    # Personal Info
    phone: Mapped[Optional[str]] = mapped_column(String(20), nullable=True)
    date_of_birth: Mapped[Optional[str]] = mapped_column(String(20), nullable=True)
    gender: Mapped[Optional[str]] = mapped_column(String(20), nullable=True)
    bio: Mapped[Optional[str]] = mapped_column(Text, nullable=True)

    # Location
    city: Mapped[Optional[str]] = mapped_column(String(100), nullable=True)
    state: Mapped[Optional[str]] = mapped_column(String(100), nullable=True)
    country: Mapped[str] = mapped_column(String(100), default="India", nullable=False)
    pincode: Mapped[Optional[str]] = mapped_column(String(10), nullable=True)

    # Education
    highest_education: Mapped[Optional[str]] = mapped_column(String(100), nullable=True)
    college_name: Mapped[Optional[str]] = mapped_column(String(255), nullable=True)
    degree: Mapped[Optional[str]] = mapped_column(String(100), nullable=True)
    branch: Mapped[Optional[str]] = mapped_column(String(100), nullable=True)
    graduation_year: Mapped[Optional[int]] = mapped_column(Integer, nullable=True)
    cgpa: Mapped[Optional[str]] = mapped_column(String(10), nullable=True)

    # Career
    current_status: Mapped[Optional[str]] = mapped_column(String(100), nullable=True)  # student/fresher/working
    experience_years: Mapped[int] = mapped_column(Integer, default=0, nullable=False)
    current_role: Mapped[Optional[str]] = mapped_column(String(100), nullable=True)
    current_company: Mapped[Optional[str]] = mapped_column(String(100), nullable=True)
    desired_role: Mapped[Optional[str]] = mapped_column(String(100), nullable=True)
    career_goals: Mapped[Optional[str]] = mapped_column(Text, nullable=True)

    # Skills & Interests (stored as JSON arrays)
    skills: Mapped[Optional[dict]] = mapped_column(JSON, nullable=True, default=list)
    interests: Mapped[Optional[dict]] = mapped_column(JSON, nullable=True, default=list)
    languages: Mapped[Optional[dict]] = mapped_column(JSON, nullable=True, default=list)

    # Social Links
    linkedin_url: Mapped[Optional[str]] = mapped_column(String(500), nullable=True)
    github_url: Mapped[Optional[str]] = mapped_column(String(500), nullable=True)
    portfolio_url: Mapped[Optional[str]] = mapped_column(String(500), nullable=True)
    twitter_url: Mapped[Optional[str]] = mapped_column(String(500), nullable=True)

    # Preferences
    preferred_domains: Mapped[Optional[dict]] = mapped_column(JSON, nullable=True, default=list)
    preferred_job_types: Mapped[Optional[dict]] = mapped_column(JSON, nullable=True, default=list)
    expected_salary: Mapped[Optional[str]] = mapped_column(String(50), nullable=True)
    willing_to_relocate: Mapped[bool] = mapped_column(default=False, nullable=False)

    # Profile completion
    profile_completion: Mapped[int] = mapped_column(Integer, default=0, nullable=False)

    created_at: Mapped[datetime] = mapped_column(
        DateTime(timezone=True), server_default=func.now(), nullable=False
    )
    updated_at: Mapped[datetime] = mapped_column(
        DateTime(timezone=True), server_default=func.now(), onupdate=func.now(), nullable=False
    )

    # Relationships
    user: Mapped["User"] = relationship("User", back_populates="profile")  # noqa: F821

    def __repr__(self) -> str:
        return f"<Profile user_id={self.user_id}>"
