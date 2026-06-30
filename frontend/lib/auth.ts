"use client";

import React, { createContext, useContext, useEffect, useState } from "react";
import type { User as FirebaseUser } from "firebase/auth";
import { onAuthChange } from "./firebase";
import type { User } from "@/types";

interface AuthContextType {
  firebaseUser: FirebaseUser | null;
  user: User | null;
  loading: boolean;
  error: string | null;
  setUser: (user: User | null) => void;
  setError: (error: string | null) => void;
}

export const AuthContext = createContext<AuthContextType>({
  firebaseUser: null,
  user: null,
  loading: true,
  error: null,
  setUser: () => {},
  setError: () => {},
});

export function AuthProvider({ children }: { children: React.ReactNode }) {
  const [firebaseUser, setFirebaseUser] = useState<FirebaseUser | null>(null);
  const [user, setUser] = useState<User | null>(null);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState<string | null>(null);

  useEffect(() => {
    const unsubscribe = onAuthChange(async (fbUser) => {
      setFirebaseUser(fbUser);

      if (fbUser) {
        try {
          const token = await fbUser.getIdToken();
          if (typeof window !== "undefined") {
            localStorage.setItem("auth_token", token);
          }

          // Create user object from Firebase user
          const appUser: User = {
            id: fbUser.uid,
            uid: fbUser.uid,
            email: fbUser.email || "",
            displayName: fbUser.displayName || "User",
            photoURL: fbUser.photoURL || undefined,
            role: "student",
            profile: {
              skills: [],
              interests: [],
            },
            xp: 0,
            level: 1,
            badges: [],
            createdAt: new Date().toISOString(),
            updatedAt: new Date().toISOString(),
          };

          setUser(appUser);
        } catch (err) {
          console.error("Auth error:", err);
          setError("Authentication error");
        }
      } else {
        setUser(null);
        if (typeof window !== "undefined") {
          localStorage.removeItem("auth_token");
        }
      }

      setLoading(false);
    });

    return () => unsubscribe();
  }, []);

  return (
    <AuthContext.Provider
      value={{ firebaseUser, user, loading, error, setUser, setError }}
    >
      {children}
    </AuthContext.Provider>
  );
}

export const useAuthContext = () => {
  const context = useContext(AuthContext);
  if (!context) {
    throw new Error("useAuthContext must be used within AuthProvider");
  }
  return context;
};
