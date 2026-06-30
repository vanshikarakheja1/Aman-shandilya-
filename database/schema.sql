-- ============================================================
-- SkillBridge AI - Complete PostgreSQL Database Schema
-- Version: 1.0.0
-- Description: Full schema for SkillBridge AI platform
-- ============================================================

-- Enable required extensions
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";
CREATE EXTENSION IF NOT EXISTS "pg_trgm";
CREATE EXTENSION IF NOT EXISTS "btree_gin";

-- ============================================================
-- UTILITY FUNCTIONS
-- ============================================================

-- Function to automatically update updated_at timestamp
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = CURRENT_TIMESTAMP;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- ============================================================
-- ENUM TYPES
-- ============================================================

CREATE TYPE user_role AS ENUM ('student', 'admin', 'moderator');
CREATE TYPE internship_type AS ENUM ('remote', 'on-site', 'hybrid');
CREATE TYPE notification_type AS ENUM ('badge', 'internship', 'assessment', 'system', 'chat', 'resume');
CREATE TYPE chat_role AS ENUM ('user', 'assistant', 'system');
CREATE TYPE difficulty_level AS ENUM ('easy', 'medium', 'hard');
CREATE TYPE condition_type AS ENUM ('assessment_count', 'assessment_score', 'chat_count', 'resume_upload', 'streak_days', 'xp_total', 'badge_count');

-- ============================================================
-- TABLE: users
-- Core authentication and account table
-- ============================================================

CREATE TABLE IF NOT EXISTS users (
    id                  UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    email               VARCHAR(255) UNIQUE NOT NULL,
    password_hash       VARCHAR(255),
    firebase_uid        VARCHAR(128) UNIQUE,
    role                user_role NOT NULL DEFAULT 'student',
    is_active           BOOLEAN NOT NULL DEFAULT TRUE,
    email_verified      BOOLEAN NOT NULL DEFAULT FALSE,
    created_at          TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at          TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT users_email_format CHECK (email ~* '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$'),
    CONSTRAINT users_auth_method CHECK (
        password_hash IS NOT NULL OR firebase_uid IS NOT NULL
    )
);

CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_users_firebase_uid ON users(firebase_uid) WHERE firebase_uid IS NOT NULL;
CREATE INDEX idx_users_role ON users(role);
CREATE INDEX idx_users_is_active ON users(is_active) WHERE is_active = TRUE;
CREATE INDEX idx_users_created_at ON users(created_at);

CREATE TRIGGER trigger_users_updated_at
    BEFORE UPDATE ON users
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

-- ============================================================
-- TABLE: profiles
-- Extended user profile information
-- ============================================================

CREATE TABLE IF NOT EXISTS profiles (
    id                  UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id             UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    full_name           VARCHAR(255),
    phone               VARCHAR(20),
    location            VARCHAR(255),
    college             VARCHAR(512),
    degree              VARCHAR(255),
    graduation_year     SMALLINT,
    percentage          NUMERIC(5, 2),
    bio                 TEXT,
    avatar_url          TEXT,
    linkedin_url        TEXT,
    github_url          TEXT,
    skills              TEXT[] DEFAULT '{}',
    interests           TEXT[] DEFAULT '{}',
    resume_url          TEXT,
    created_at          TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at          TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT profiles_user_id_unique UNIQUE (user_id),
    CONSTRAINT profiles_graduation_year_range CHECK (
        graduation_year IS NULL OR (graduation_year BETWEEN 2000 AND 2040)
    ),
    CONSTRAINT profiles_percentage_range CHECK (
        percentage IS NULL OR (percentage BETWEEN 0 AND 100)
    ),
    CONSTRAINT profiles_linkedin_url_format CHECK (
        linkedin_url IS NULL OR linkedin_url ~* '^https?://(www\.)?linkedin\.com/.*'
    ),
    CONSTRAINT profiles_github_url_format CHECK (
        github_url IS NULL OR github_url ~* '^https?://(www\.)?github\.com/.*'
    )
);

CREATE INDEX idx_profiles_user_id ON profiles(user_id);
CREATE INDEX idx_profiles_location ON profiles(location);
CREATE INDEX idx_profiles_college ON profiles(college);
CREATE INDEX idx_profiles_graduation_year ON profiles(graduation_year);
CREATE INDEX idx_profiles_skills ON profiles USING GIN(skills);
CREATE INDEX idx_profiles_interests ON profiles USING GIN(interests);

CREATE TRIGGER trigger_profiles_updated_at
    BEFORE UPDATE ON profiles
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

-- ============================================================
-- TABLE: assessment_questions
-- Bank of questions for domain assessments
-- ============================================================

CREATE TABLE IF NOT EXISTS assessment_questions (
    id                  UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    domain              VARCHAR(100) NOT NULL,
    question            TEXT NOT NULL,
    options             JSONB NOT NULL,
    correct_answer      VARCHAR(10) NOT NULL,
    explanation         TEXT,
    difficulty          difficulty_level NOT NULL DEFAULT 'medium',
    tags                TEXT[] DEFAULT '{}',
    is_active           BOOLEAN NOT NULL DEFAULT TRUE,
    created_at          TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at          TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT assessment_questions_options_format CHECK (
        jsonb_typeof(options) = 'array' AND jsonb_array_length(options) >= 2
    )
);

CREATE INDEX idx_assessment_questions_domain ON assessment_questions(domain);
CREATE INDEX idx_assessment_questions_difficulty ON assessment_questions(difficulty);
CREATE INDEX idx_assessment_questions_is_active ON assessment_questions(is_active) WHERE is_active = TRUE;
CREATE INDEX idx_assessment_questions_tags ON assessment_questions USING GIN(tags);
CREATE INDEX idx_assessment_questions_domain_difficulty ON assessment_questions(domain, difficulty);

CREATE TRIGGER trigger_assessment_questions_updated_at
    BEFORE UPDATE ON assessment_questions
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

-- ============================================================
-- TABLE: assessments
-- Records of user assessment attempts
-- ============================================================

CREATE TABLE IF NOT EXISTS assessments (
    id                  UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id             UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    domain              VARCHAR(100) NOT NULL,
    score               NUMERIC(5, 2) NOT NULL DEFAULT 0,
    total_questions     INTEGER NOT NULL,
    correct_answers     INTEGER NOT NULL DEFAULT 0,
    time_taken          INTEGER,  -- in seconds
    question_ids        UUID[] DEFAULT '{}',
    answers             JSONB DEFAULT '{}',  -- {question_id: selected_answer}
    completed_at        TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT assessments_score_range CHECK (score BETWEEN 0 AND 100),
    CONSTRAINT assessments_correct_answers_range CHECK (
        correct_answers >= 0 AND correct_answers <= total_questions
    ),
    CONSTRAINT assessments_total_questions_positive CHECK (total_questions > 0),
    CONSTRAINT assessments_time_taken_positive CHECK (time_taken IS NULL OR time_taken > 0)
);

CREATE INDEX idx_assessments_user_id ON assessments(user_id);
CREATE INDEX idx_assessments_domain ON assessments(domain);
CREATE INDEX idx_assessments_score ON assessments(score);
CREATE INDEX idx_assessments_completed_at ON assessments(completed_at);
CREATE INDEX idx_assessments_user_domain ON assessments(user_id, domain);

-- ============================================================
-- TABLE: career_recommendations
-- AI-generated career guidance records
-- ============================================================

CREATE TABLE IF NOT EXISTS career_recommendations (
    id                  UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id             UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    query               TEXT NOT NULL,
    response            JSONB NOT NULL,
    model_used          VARCHAR(100) DEFAULT 'gpt-4',
    tokens_used         INTEGER,
    created_at          TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_career_recommendations_user_id ON career_recommendations(user_id);
CREATE INDEX idx_career_recommendations_created_at ON career_recommendations(created_at);
CREATE INDEX idx_career_recommendations_response ON career_recommendations USING GIN(response);

-- ============================================================
-- TABLE: resume_uploads
-- Tracks uploaded resume files
-- ============================================================

CREATE TABLE IF NOT EXISTS resume_uploads (
    id                  UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id             UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    filename            VARCHAR(512) NOT NULL,
    original_filename   VARCHAR(512) NOT NULL,
    file_url            TEXT NOT NULL,
    file_size           INTEGER NOT NULL,  -- in bytes
    mime_type           VARCHAR(100) DEFAULT 'application/pdf',
    cloudinary_id       VARCHAR(512),
    is_active           BOOLEAN NOT NULL DEFAULT TRUE,
    uploaded_at         TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT resume_uploads_file_size_positive CHECK (file_size > 0),
    CONSTRAINT resume_uploads_file_size_limit CHECK (file_size <= 10485760)  -- 10MB limit
);

CREATE INDEX idx_resume_uploads_user_id ON resume_uploads(user_id);
CREATE INDEX idx_resume_uploads_uploaded_at ON resume_uploads(uploaded_at);
CREATE INDEX idx_resume_uploads_is_active ON resume_uploads(user_id, is_active) WHERE is_active = TRUE;

-- ============================================================
-- TABLE: resume_reports
-- AI-generated resume analysis reports
-- ============================================================

CREATE TABLE IF NOT EXISTS resume_reports (
    id                  UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    upload_id           UUID NOT NULL REFERENCES resume_uploads(id) ON DELETE CASCADE,
    ats_score           NUMERIC(5, 2) NOT NULL DEFAULT 0,
    grammar_score       NUMERIC(5, 2) NOT NULL DEFAULT 0,
    skills_score        NUMERIC(5, 2) NOT NULL DEFAULT 0,
    sections_score      NUMERIC(5, 2) NOT NULL DEFAULT 0,
    overall_score       NUMERIC(5, 2) NOT NULL DEFAULT 0,
    missing_skills      TEXT[] DEFAULT '{}',
    strengths           TEXT[] DEFAULT '{}',
    suggestions         TEXT[] DEFAULT '{}',
    raw_report          JSONB NOT NULL DEFAULT '{}',
    created_at          TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT resume_reports_upload_id_unique UNIQUE (upload_id),
    CONSTRAINT resume_reports_ats_score_range CHECK (ats_score BETWEEN 0 AND 100),
    CONSTRAINT resume_reports_grammar_score_range CHECK (grammar_score BETWEEN 0 AND 100),
    CONSTRAINT resume_reports_skills_score_range CHECK (skills_score BETWEEN 0 AND 100),
    CONSTRAINT resume_reports_sections_score_range CHECK (sections_score BETWEEN 0 AND 100),
    CONSTRAINT resume_reports_overall_score_range CHECK (overall_score BETWEEN 0 AND 100)
);

CREATE INDEX idx_resume_reports_upload_id ON resume_reports(upload_id);
CREATE INDEX idx_resume_reports_overall_score ON resume_reports(overall_score);
CREATE INDEX idx_resume_reports_created_at ON resume_reports(created_at);

-- ============================================================
-- TABLE: learning_roadmaps
-- AI-generated personalized learning roadmaps
-- ============================================================

CREATE TABLE IF NOT EXISTS learning_roadmaps (
    id                  UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id             UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    goal                TEXT NOT NULL,
    duration            INTEGER NOT NULL,  -- in weeks
    domain              VARCHAR(100) NOT NULL,
    roadmap_data        JSONB NOT NULL DEFAULT '{}',
    is_active           BOOLEAN NOT NULL DEFAULT TRUE,
    created_at          TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at          TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT learning_roadmaps_duration_positive CHECK (duration > 0 AND duration <= 104)
);

CREATE INDEX idx_learning_roadmaps_user_id ON learning_roadmaps(user_id);
CREATE INDEX idx_learning_roadmaps_domain ON learning_roadmaps(domain);
CREATE INDEX idx_learning_roadmaps_created_at ON learning_roadmaps(created_at);
CREATE INDEX idx_learning_roadmaps_roadmap_data ON learning_roadmaps USING GIN(roadmap_data);

CREATE TRIGGER trigger_learning_roadmaps_updated_at
    BEFORE UPDATE ON learning_roadmaps
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

-- ============================================================
-- TABLE: internships
-- Internship listings database
-- ============================================================

CREATE TABLE IF NOT EXISTS internships (
    id                  UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    title               VARCHAR(512) NOT NULL,
    company             VARCHAR(255) NOT NULL,
    location            VARCHAR(255) NOT NULL,
    type                internship_type NOT NULL DEFAULT 'on-site',
    salary_range        VARCHAR(100),
    description         TEXT NOT NULL,
    skills_required     TEXT[] DEFAULT '{}',
    apply_url           TEXT,
    is_remote           BOOLEAN NOT NULL DEFAULT FALSE,
    is_active           BOOLEAN NOT NULL DEFAULT TRUE,
    posted_at           TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    deadline            TIMESTAMPTZ,
    views_count         INTEGER NOT NULL DEFAULT 0,
    applications_count  INTEGER NOT NULL DEFAULT 0,
    domain              VARCHAR(100),
    experience_level    VARCHAR(50) DEFAULT 'fresher',
    duration            VARCHAR(100),

    CONSTRAINT internships_title_not_empty CHECK (length(trim(title)) > 0),
    CONSTRAINT internships_company_not_empty CHECK (length(trim(company)) > 0),
    CONSTRAINT internships_views_non_negative CHECK (views_count >= 0),
    CONSTRAINT internships_applications_non_negative CHECK (applications_count >= 0)
);

CREATE INDEX idx_internships_company ON internships(company);
CREATE INDEX idx_internships_location ON internships(location);
CREATE INDEX idx_internships_type ON internships(type);
CREATE INDEX idx_internships_is_active ON internships(is_active) WHERE is_active = TRUE;
CREATE INDEX idx_internships_is_remote ON internships(is_remote);
CREATE INDEX idx_internships_domain ON internships(domain);
CREATE INDEX idx_internships_posted_at ON internships(posted_at DESC);
CREATE INDEX idx_internships_deadline ON internships(deadline);
CREATE INDEX idx_internships_skills ON internships USING GIN(skills_required);
CREATE INDEX idx_internships_search ON internships USING GIN(
    to_tsvector('english', coalesce(title, '') || ' ' || coalesce(company, '') || ' ' || coalesce(description, ''))
);

-- ============================================================
-- TABLE: internship_bookmarks
-- User bookmarked internships
-- ============================================================

CREATE TABLE IF NOT EXISTS internship_bookmarks (
    id                  UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id             UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    internship_id       UUID NOT NULL REFERENCES internships(id) ON DELETE CASCADE,
    created_at          TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT internship_bookmarks_unique UNIQUE (user_id, internship_id)
);

CREATE INDEX idx_internship_bookmarks_user_id ON internship_bookmarks(user_id);
CREATE INDEX idx_internship_bookmarks_internship_id ON internship_bookmarks(internship_id);
CREATE INDEX idx_internship_bookmarks_created_at ON internship_bookmarks(created_at);

-- ============================================================
-- TABLE: badges
-- Achievement badge definitions
-- ============================================================

CREATE TABLE IF NOT EXISTS badges (
    id                  UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    name                VARCHAR(255) NOT NULL UNIQUE,
    description         TEXT NOT NULL,
    icon                VARCHAR(10) NOT NULL,  -- emoji or icon identifier
    xp_reward           INTEGER NOT NULL DEFAULT 0,
    condition_type      condition_type NOT NULL,
    condition_value     INTEGER NOT NULL DEFAULT 1,
    is_active           BOOLEAN NOT NULL DEFAULT TRUE,
    created_at          TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT badges_xp_reward_non_negative CHECK (xp_reward >= 0),
    CONSTRAINT badges_condition_value_positive CHECK (condition_value > 0)
);

CREATE INDEX idx_badges_condition_type ON badges(condition_type);
CREATE INDEX idx_badges_is_active ON badges(is_active) WHERE is_active = TRUE;

-- ============================================================
-- TABLE: user_badges
-- Badges earned by users
-- ============================================================

CREATE TABLE IF NOT EXISTS user_badges (
    id                  UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id             UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    badge_id            UUID NOT NULL REFERENCES badges(id) ON DELETE CASCADE,
    earned_at           TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT user_badges_unique UNIQUE (user_id, badge_id)
);

CREATE INDEX idx_user_badges_user_id ON user_badges(user_id);
CREATE INDEX idx_user_badges_badge_id ON user_badges(badge_id);
CREATE INDEX idx_user_badges_earned_at ON user_badges(earned_at);

-- ============================================================
-- TABLE: user_xp
-- User experience points and level tracking
-- ============================================================

CREATE TABLE IF NOT EXISTS user_xp (
    id                  UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id             UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    total_xp            INTEGER NOT NULL DEFAULT 0,
    level               INTEGER NOT NULL DEFAULT 1,
    daily_streak        INTEGER NOT NULL DEFAULT 0,
    last_active         TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    weekly_xp           INTEGER NOT NULL DEFAULT 0,
    monthly_xp          INTEGER NOT NULL DEFAULT 0,
    created_at          TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at          TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT user_xp_user_id_unique UNIQUE (user_id),
    CONSTRAINT user_xp_total_xp_non_negative CHECK (total_xp >= 0),
    CONSTRAINT user_xp_level_positive CHECK (level >= 1),
    CONSTRAINT user_xp_daily_streak_non_negative CHECK (daily_streak >= 0)
);

CREATE INDEX idx_user_xp_user_id ON user_xp(user_id);
CREATE INDEX idx_user_xp_total_xp ON user_xp(total_xp DESC);
CREATE INDEX idx_user_xp_level ON user_xp(level);
CREATE INDEX idx_user_xp_daily_streak ON user_xp(daily_streak DESC);

CREATE TRIGGER trigger_user_xp_updated_at
    BEFORE UPDATE ON user_xp
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

-- ============================================================
-- TABLE: chat_sessions
-- AI chat conversation sessions
-- ============================================================

CREATE TABLE IF NOT EXISTS chat_sessions (
    id                  UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id             UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    title               VARCHAR(512) NOT NULL DEFAULT 'New Chat',
    is_archived         BOOLEAN NOT NULL DEFAULT FALSE,
    created_at          TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at          TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_chat_sessions_user_id ON chat_sessions(user_id);
CREATE INDEX idx_chat_sessions_created_at ON chat_sessions(created_at DESC);
CREATE INDEX idx_chat_sessions_is_archived ON chat_sessions(user_id, is_archived);

CREATE TRIGGER trigger_chat_sessions_updated_at
    BEFORE UPDATE ON chat_sessions
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

-- ============================================================
-- TABLE: chat_messages
-- Individual messages within chat sessions
-- ============================================================

CREATE TABLE IF NOT EXISTS chat_messages (
    id                  UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    session_id          UUID NOT NULL REFERENCES chat_sessions(id) ON DELETE CASCADE,
    role                chat_role NOT NULL,
    content             TEXT NOT NULL,
    tokens_used         INTEGER,
    model_used          VARCHAR(100),
    metadata            JSONB DEFAULT '{}',
    created_at          TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT chat_messages_content_not_empty CHECK (length(trim(content)) > 0)
);

CREATE INDEX idx_chat_messages_session_id ON chat_messages(session_id);
CREATE INDEX idx_chat_messages_created_at ON chat_messages(created_at);
CREATE INDEX idx_chat_messages_role ON chat_messages(role);
CREATE INDEX idx_chat_messages_session_created ON chat_messages(session_id, created_at);

-- ============================================================
-- TABLE: notifications
-- User notification records
-- ============================================================

CREATE TABLE IF NOT EXISTS notifications (
    id                  UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id             UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    title               VARCHAR(255) NOT NULL,
    message             TEXT NOT NULL,
    type                notification_type NOT NULL DEFAULT 'system',
    is_read             BOOLEAN NOT NULL DEFAULT FALSE,
    action_url          TEXT,
    metadata            JSONB DEFAULT '{}',
    created_at          TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT notifications_title_not_empty CHECK (length(trim(title)) > 0)
);

CREATE INDEX idx_notifications_user_id ON notifications(user_id);
CREATE INDEX idx_notifications_is_read ON notifications(user_id, is_read) WHERE is_read = FALSE;
CREATE INDEX idx_notifications_type ON notifications(type);
CREATE INDEX idx_notifications_created_at ON notifications(created_at DESC);

-- ============================================================
-- TABLE: xp_transactions
-- Log of all XP earning events
-- ============================================================

CREATE TABLE IF NOT EXISTS xp_transactions (
    id                  UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id             UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    amount              INTEGER NOT NULL,
    reason              VARCHAR(255) NOT NULL,
    reference_id        UUID,
    reference_type      VARCHAR(100),
    created_at          TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_xp_transactions_user_id ON xp_transactions(user_id);
CREATE INDEX idx_xp_transactions_created_at ON xp_transactions(created_at DESC);
CREATE INDEX idx_xp_transactions_reason ON xp_transactions(reason);

-- ============================================================
-- TABLE: domains
-- Career domain definitions
-- ============================================================

CREATE TABLE IF NOT EXISTS domains (
    id                  UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    name                VARCHAR(100) NOT NULL UNIQUE,
    slug                VARCHAR(100) NOT NULL UNIQUE,
    description         TEXT,
    icon                VARCHAR(10),
    color               VARCHAR(20),
    skills              TEXT[] DEFAULT '{}',
    is_active           BOOLEAN NOT NULL DEFAULT TRUE,
    sort_order          INTEGER DEFAULT 0,
    created_at          TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_domains_slug ON domains(slug);
CREATE INDEX idx_domains_is_active ON domains(is_active) WHERE is_active = TRUE;
CREATE INDEX idx_domains_sort_order ON domains(sort_order);

-- ============================================================
-- VIEWS
-- ============================================================

-- View: user_dashboard_stats
CREATE OR REPLACE VIEW user_dashboard_stats AS
SELECT
    u.id AS user_id,
    u.email,
    p.full_name,
    p.avatar_url,
    COALESCE(ux.total_xp, 0) AS total_xp,
    COALESCE(ux.level, 1) AS level,
    COALESCE(ux.daily_streak, 0) AS daily_streak,
    COUNT(DISTINCT a.id) AS total_assessments,
    COALESCE(AVG(a.score), 0) AS avg_assessment_score,
    COUNT(DISTINCT ru.id) AS total_resumes_uploaded,
    COUNT(DISTINCT ub.id) AS badges_earned,
    COUNT(DISTINCT cs.id) AS total_chat_sessions,
    COUNT(DISTINCT ib.id) AS bookmarked_internships
FROM users u
LEFT JOIN profiles p ON p.user_id = u.id
LEFT JOIN user_xp ux ON ux.user_id = u.id
LEFT JOIN assessments a ON a.user_id = u.id
LEFT JOIN resume_uploads ru ON ru.user_id = u.id AND ru.is_active = TRUE
LEFT JOIN user_badges ub ON ub.user_id = u.id
LEFT JOIN chat_sessions cs ON cs.user_id = u.id AND cs.is_archived = FALSE
LEFT JOIN internship_bookmarks ib ON ib.user_id = u.id
WHERE u.is_active = TRUE
GROUP BY u.id, u.email, p.full_name, p.avatar_url, ux.total_xp, ux.level, ux.daily_streak;

-- View: leaderboard
CREATE OR REPLACE VIEW leaderboard AS
SELECT
    u.id AS user_id,
    COALESCE(p.full_name, u.email) AS display_name,
    p.avatar_url,
    p.college,
    COALESCE(ux.total_xp, 0) AS total_xp,
    COALESCE(ux.level, 1) AS level,
    COALESCE(ux.daily_streak, 0) AS daily_streak,
    COUNT(DISTINCT ub.id) AS badges_count,
    RANK() OVER (ORDER BY COALESCE(ux.total_xp, 0) DESC) AS rank
FROM users u
LEFT JOIN profiles p ON p.user_id = u.id
LEFT JOIN user_xp ux ON ux.user_id = u.id
LEFT JOIN user_badges ub ON ub.user_id = u.id
WHERE u.is_active = TRUE AND u.role = 'student'
GROUP BY u.id, u.email, p.full_name, p.avatar_url, p.college, ux.total_xp, ux.level, ux.daily_streak;

-- ============================================================
-- FUNCTIONS
-- ============================================================

-- Function to calculate user level from XP
CREATE OR REPLACE FUNCTION calculate_level(xp INTEGER)
RETURNS INTEGER AS $$
DECLARE
    lvl INTEGER := 1;
    xp_threshold INTEGER := 100;
BEGIN
    WHILE xp >= xp_threshold LOOP
        lvl := lvl + 1;
        xp_threshold := xp_threshold + (lvl * 150);
    END LOOP;
    RETURN lvl;
END;
$$ LANGUAGE plpgsql IMMUTABLE;

-- Function to award XP to user
CREATE OR REPLACE FUNCTION award_xp(
    p_user_id UUID,
    p_amount INTEGER,
    p_reason VARCHAR,
    p_reference_id UUID DEFAULT NULL,
    p_reference_type VARCHAR DEFAULT NULL
)
RETURNS TABLE(new_total_xp INTEGER, new_level INTEGER, leveled_up BOOLEAN) AS $$
DECLARE
    v_old_level INTEGER;
    v_new_level INTEGER;
    v_new_total INTEGER;
BEGIN
    -- Insert XP record if not exists
    INSERT INTO user_xp (user_id, total_xp, level)
    VALUES (p_user_id, 0, 1)
    ON CONFLICT (user_id) DO NOTHING;

    -- Get current level
    SELECT level INTO v_old_level FROM user_xp WHERE user_id = p_user_id;

    -- Update XP
    UPDATE user_xp
    SET
        total_xp = total_xp + p_amount,
        weekly_xp = weekly_xp + p_amount,
        monthly_xp = monthly_xp + p_amount,
        last_active = CURRENT_TIMESTAMP
    WHERE user_id = p_user_id
    RETURNING total_xp INTO v_new_total;

    -- Calculate new level
    v_new_level := calculate_level(v_new_total);

    -- Update level if changed
    IF v_new_level != v_old_level THEN
        UPDATE user_xp SET level = v_new_level WHERE user_id = p_user_id;
    END IF;

    -- Log transaction
    INSERT INTO xp_transactions (user_id, amount, reason, reference_id, reference_type)
    VALUES (p_user_id, p_amount, p_reason, p_reference_id, p_reference_type);

    RETURN QUERY SELECT v_new_total, v_new_level, (v_new_level > v_old_level);
END;
$$ LANGUAGE plpgsql;

-- Function to update chat session title from first message
CREATE OR REPLACE FUNCTION update_chat_session_title()
RETURNS TRIGGER AS $$
BEGIN
    IF NEW.role = 'user' THEN
        UPDATE chat_sessions
        SET title = LEFT(NEW.content, 100),
            updated_at = CURRENT_TIMESTAMP
        WHERE id = NEW.session_id
          AND title = 'New Chat';
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trigger_update_chat_session_title
    AFTER INSERT ON chat_messages
    FOR EACH ROW EXECUTE FUNCTION update_chat_session_title();

-- ============================================================
-- COMMENTS
-- ============================================================

COMMENT ON TABLE users IS 'Core user authentication and account management table';
COMMENT ON TABLE profiles IS 'Extended user profile information for SkillBridge AI';
COMMENT ON TABLE assessments IS 'Records of skill assessment attempts by users';
COMMENT ON TABLE assessment_questions IS 'Question bank for domain-specific skill assessments';
COMMENT ON TABLE career_recommendations IS 'AI-generated career guidance and recommendations';
COMMENT ON TABLE resume_uploads IS 'Uploaded resume file tracking';
COMMENT ON TABLE resume_reports IS 'AI-generated resume analysis reports with scores';
COMMENT ON TABLE learning_roadmaps IS 'Personalized AI-generated learning roadmaps';
COMMENT ON TABLE internships IS 'Internship opportunity listings';
COMMENT ON TABLE internship_bookmarks IS 'User bookmarked internship opportunities';
COMMENT ON TABLE badges IS 'Achievement badge definitions and reward configuration';
COMMENT ON TABLE user_badges IS 'Badges earned by users through platform achievements';
COMMENT ON TABLE user_xp IS 'User experience points, levels, and streak tracking';
COMMENT ON TABLE chat_sessions IS 'AI mentor chat conversation sessions';
COMMENT ON TABLE chat_messages IS 'Individual messages within AI chat sessions';
COMMENT ON TABLE notifications IS 'User notification records and delivery tracking';
COMMENT ON TABLE xp_transactions IS 'Audit log of all XP earning events';
COMMENT ON TABLE domains IS 'Career domain definitions for assessments and roadmaps';

-- ============================================================
-- END OF SCHEMA
-- ============================================================
