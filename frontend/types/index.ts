// All TypeScript types for SkillBridge AI

// ==================== USER TYPES ====================
export interface User {
  id: string;
  uid: string;
  email: string;
  displayName: string;
  photoURL?: string;
  role: "student" | "admin";
  profile: UserProfile;
  xp: number;
  level: number;
  badges: Badge[];
  createdAt: string;
  updatedAt: string;
}

export interface UserProfile {
  bio?: string;
  college?: string;
  degree?: string;
  year?: string;
  skills: string[];
  interests: string[];
  location?: string;
  linkedIn?: string;
  github?: string;
  website?: string;
  targetRole?: string;
  experience?: string;
}

// ==================== AUTH TYPES ====================
export interface AuthState {
  user: User | null;
  loading: boolean;
  error: string | null;
}

export interface LoginCredentials {
  email: string;
  password: string;
}

export interface RegisterCredentials {
  name: string;
  email: string;
  password: string;
  confirmPassword: string;
  college?: string;
  degree?: string;
}

// ==================== CAREER TYPES ====================
export interface CareerPath {
  id: string;
  title: string;
  domain: string;
  description: string;
  requiredSkills: string[];
  salary: {
    min: number;
    max: number;
    currency: string;
  };
  growthRate: string;
  difficulty: "beginner" | "intermediate" | "advanced";
  timeToLearn: string;
  resources: Resource[];
  jobs: string[];
  icon: string;
  color: string;
}

export interface CareerAnalysis {
  recommendedPaths: CareerPath[];
  currentSkillMatch: number;
  topRecommendation: CareerPath;
  skillGaps: string[];
  strengths: string[];
  actionPlan: ActionItem[];
}

export interface ActionItem {
  title: string;
  description: string;
  priority: "high" | "medium" | "low";
  timeframe: string;
  resources: Resource[];
}

export interface Resource {
  title: string;
  url: string;
  type: "course" | "article" | "video" | "book" | "project";
  platform?: string;
  free: boolean;
}

// ==================== INTERNSHIP TYPES ====================
export interface Internship {
  id: string;
  title: string;
  company: string;
  companyLogo?: string;
  location: string;
  type: "remote" | "onsite" | "hybrid";
  duration: string;
  stipend: {
    amount: number;
    currency: string;
    period: string;
  };
  domain: string;
  skills: string[];
  description: string;
  requirements: string[];
  responsibilities: string[];
  deadline: string;
  postedAt: string;
  featured: boolean;
  applicants: number;
  url: string;
  matchScore?: number;
}

export interface InternshipFilters {
  domain?: string;
  type?: string;
  location?: string;
  stipendMin?: number;
  duration?: string;
  search?: string;
  skills?: string[];
}

// ==================== RESUME TYPES ====================
export interface ResumeAnalysis {
  id: string;
  fileName: string;
  uploadedAt: string;
  atsScore: number;
  sections: ResumeSection[];
  keywords: KeywordAnalysis;
  improvements: Improvement[];
  strengths: string[];
  overallFeedback: string;
  skillsFound: string[];
  missingKeywords: string[];
}

export interface ResumeSection {
  name: string;
  present: boolean;
  score: number;
  feedback: string;
  suggestions: string[];
}

export interface KeywordAnalysis {
  found: string[];
  missing: string[];
  density: number;
}

export interface Improvement {
  section: string;
  issue: string;
  suggestion: string;
  priority: "high" | "medium" | "low";
  impact: string;
}

// ==================== ASSESSMENT TYPES ====================
export interface Domain {
  id: string;
  name: string;
  description: string;
  icon: string;
  color: string;
  totalQuestions: number;
  estimatedTime: string;
  difficulty: "beginner" | "intermediate" | "advanced";
  topics: string[];
}

export interface Question {
  id: string;
  text: string;
  options: Option[];
  correctAnswer: string;
  explanation: string;
  difficulty: "easy" | "medium" | "hard";
  topic: string;
  points: number;
}

export interface Option {
  id: string;
  text: string;
}

export interface AssessmentResult {
  id: string;
  domain: string;
  score: number;
  totalQuestions: number;
  correctAnswers: number;
  timeTaken: number;
  xpEarned: number;
  level: string;
  feedback: string;
  topicBreakdown: TopicScore[];
  recommendations: string[];
  completedAt: string;
}

export interface TopicScore {
  topic: string;
  correct: number;
  total: number;
  percentage: number;
}

// ==================== ROADMAP TYPES ====================
export interface Roadmap {
  id: string;
  title: string;
  domain: string;
  description: string;
  totalDuration: string;
  phases: RoadmapPhase[];
  createdAt: string;
  progress: number;
}

export interface RoadmapPhase {
  id: string;
  title: string;
  description: string;
  duration: string;
  order: number;
  status: "not_started" | "in_progress" | "completed";
  milestones: Milestone[];
  resources: Resource[];
}

export interface Milestone {
  id: string;
  title: string;
  description: string;
  completed: boolean;
  type: "skill" | "project" | "certification" | "assessment";
}

// ==================== CHAT TYPES ====================
export interface ChatMessage {
  id: string;
  role: "user" | "assistant";
  content: string;
  timestamp: string;
  isLoading?: boolean;
}

export interface ChatSession {
  id: string;
  title: string;
  messages: ChatMessage[];
  createdAt: string;
  updatedAt: string;
}

// ==================== GAMIFICATION TYPES ====================
export interface Badge {
  id: string;
  name: string;
  description: string;
  icon: string;
  color: string;
  rarity: "common" | "rare" | "epic" | "legendary";
  earnedAt?: string;
}

export interface LeaderboardEntry {
  rank: number;
  userId: string;
  displayName: string;
  photoURL?: string;
  college?: string;
  xp: number;
  level: number;
  badges: number;
  assessmentScore: number;
  trend: "up" | "down" | "same";
}

export interface XPActivity {
  id: string;
  type: "assessment" | "resume" | "internship" | "login" | "profile" | "roadmap" | "chat";
  xpEarned: number;
  description: string;
  timestamp: string;
}

// ==================== DASHBOARD TYPES ====================
export interface DashboardStats {
  assessmentsTaken: number;
  resumeAnalyses: number;
  internshipsApplied: number;
  careerPathsExplored: number;
  xpTotal: number;
  currentLevel: number;
  nextLevelXP: number;
  currentLevelXP: number;
  streakDays: number;
  rank: number;
}

export interface ActivityItem {
  id: string;
  type: string;
  title: string;
  description: string;
  icon: string;
  color: string;
  timestamp: string;
  xp?: number;
}

export interface SkillProgress {
  skill: string;
  level: number;
  percentage: number;
  color: string;
}

// ==================== API TYPES ====================
export interface ApiResponse<T> {
  success: boolean;
  data: T;
  message?: string;
  error?: string;
}

export interface PaginatedResponse<T> {
  items: T[];
  total: number;
  page: number;
  pageSize: number;
  hasMore: boolean;
}

// ==================== FORM TYPES ====================
export interface CareerFormData {
  currentSkills: string[];
  interests: string[];
  targetRole: string;
  experience: string;
  education: string;
  preferredWorkType: string;
  salaryExpectation: string;
}

export interface ContactFormData {
  name: string;
  email: string;
  subject: string;
  message: string;
}

// ==================== NOTIFICATION TYPES ====================
export interface Notification {
  id: string;
  title: string;
  message: string;
  type: "info" | "success" | "warning" | "error";
  read: boolean;
  timestamp: string;
  link?: string;
}

// ==================== FILTER TYPES ====================
export type SortOrder = "asc" | "desc";

export interface FilterState {
  search: string;
  sortBy: string;
  sortOrder: SortOrder;
  page: number;
  pageSize: number;
}
