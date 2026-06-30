import axios from "axios";

const API_BASE_URL = process.env.NEXT_PUBLIC_API_URL || "http://localhost:8000";

export const api = axios.create({
  baseURL: API_BASE_URL,
  timeout: 30000,
  headers: {
    "Content-Type": "application/json",
  },
});

// Request interceptor - add auth token
api.interceptors.request.use(
  async (config) => {
    if (typeof window !== "undefined") {
      const token = localStorage.getItem("auth_token");
      if (token) {
        config.headers.Authorization = `Bearer ${token}`;
      }
    }
    return config;
  },
  (error) => {
    return Promise.reject(error);
  }
);

// Response interceptor - handle errors
api.interceptors.response.use(
  (response) => response,
  async (error) => {
    const originalRequest = error.config;

    if (error.response?.status === 401 && !originalRequest._retry) {
      originalRequest._retry = true;

      // Try to refresh token
      try {
        const { auth } = await import("./firebase");
        const user = auth.currentUser;
        if (user) {
          const newToken = await user.getIdToken(true);
          localStorage.setItem("auth_token", newToken);
          originalRequest.headers.Authorization = `Bearer ${newToken}`;
          return api(originalRequest);
        }
      } catch {
        localStorage.removeItem("auth_token");
        window.location.href = "/auth/login";
      }
    }

    return Promise.reject(error);
  }
);

// API endpoints
export const endpoints = {
  // Auth
  auth: {
    login: "/api/auth/login",
    register: "/api/auth/register",
    logout: "/api/auth/logout",
    profile: "/api/auth/profile",
  },

  // Career
  career: {
    analyze: "/api/career/analyze",
    paths: "/api/career/paths",
    recommendations: "/api/career/recommendations",
  },

  // Internships
  internships: {
    list: "/api/internships",
    search: "/api/internships/search",
    apply: (id: string) => `/api/internships/${id}/apply`,
    featured: "/api/internships/featured",
  },

  // Resume
  resume: {
    upload: "/api/resume/upload",
    analyze: "/api/resume/analyze",
    history: "/api/resume/history",
    report: (id: string) => `/api/resume/report/${id}`,
  },

  // Assessment
  assessment: {
    domains: "/api/assessment/domains",
    questions: (domain: string) => `/api/assessment/questions/${domain}`,
    submit: "/api/assessment/submit",
    results: "/api/assessment/results",
    history: "/api/assessment/history",
  },

  // Roadmap
  roadmap: {
    generate: "/api/roadmap/generate",
    list: "/api/roadmap",
    get: (id: string) => `/api/roadmap/${id}`,
    update: (id: string) => `/api/roadmap/${id}`,
  },

  // Chat
  chat: {
    send: "/api/chat/send",
    history: "/api/chat/history",
    sessions: "/api/chat/sessions",
  },

  // Dashboard
  dashboard: {
    stats: "/api/dashboard/stats",
    activity: "/api/dashboard/activity",
    progress: "/api/dashboard/progress",
  },

  // Leaderboard
  leaderboard: {
    global: "/api/leaderboard/global",
    college: "/api/leaderboard/college",
    friends: "/api/leaderboard/friends",
  },

  // User
  user: {
    profile: "/api/user/profile",
    update: "/api/user/profile",
    badges: "/api/user/badges",
    xp: "/api/user/xp",
  },
};

export default api;
