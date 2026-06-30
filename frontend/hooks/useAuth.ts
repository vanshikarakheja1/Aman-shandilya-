"use client";

import { useAuthContext } from "@/lib/auth";
import { signInWithEmail, signInWithGoogle, signOutUser, signUpWithEmail } from "@/lib/firebase";
import { useRouter } from "next/navigation";
import { useState } from "react";

export function useAuth() {
  const { firebaseUser, user, loading, error, setError } = useAuthContext();
  const router = useRouter();
  const [isSubmitting, setIsSubmitting] = useState(false);

  const login = async (email: string, password: string) => {
    setIsSubmitting(true);
    setError(null);
    try {
      const { user: fbUser, error: authError } = await signInWithEmail(email, password);
      if (authError) {
        setError(authError);
        return false;
      }
      if (fbUser) {
        router.push("/dashboard");
        return true;
      }
      return false;
    } finally {
      setIsSubmitting(false);
    }
  };

  const loginWithGoogle = async () => {
    setIsSubmitting(true);
    setError(null);
    try {
      const { user: fbUser, error: authError } = await signInWithGoogle();
      if (authError) {
        setError(authError);
        return false;
      }
      if (fbUser) {
        router.push("/dashboard");
        return true;
      }
      return false;
    } finally {
      setIsSubmitting(false);
    }
  };

  const register = async (
    name: string,
    email: string,
    password: string
  ) => {
    setIsSubmitting(true);
    setError(null);
    try {
      const { user: fbUser, error: authError } = await signUpWithEmail(email, password, name);
      if (authError) {
        setError(authError);
        return false;
      }
      if (fbUser) {
        router.push("/dashboard");
        return true;
      }
      return false;
    } finally {
      setIsSubmitting(false);
    }
  };

  const logout = async () => {
    await signOutUser();
    router.push("/");
  };

  return {
    user,
    firebaseUser,
    loading,
    error,
    isSubmitting,
    isAuthenticated: !!firebaseUser,
    login,
    loginWithGoogle,
    register,
    logout,
  };
}
