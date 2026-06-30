"use client";

import { useMutation, useQuery } from "@tanstack/react-query";
import { api, endpoints } from "@/lib/api";
import type { AssessmentResult, Domain, Question } from "@/types";
import { useState } from "react";

export function useAssessment() {
  const [currentQuestion, setCurrentQuestion] = useState(0);
  const [answers, setAnswers] = useState<Record<string, string>>({});
  const [timeLeft, setTimeLeft] = useState(0);

  const { data: domains, isLoading: domainsLoading } = useQuery<Domain[]>({
    queryKey: ["assessment-domains"],
    queryFn: async () => {
      const response = await api.get(endpoints.assessment.domains);
      return response.data.data;
    },
  });

  const fetchQuestions = async (domain: string): Promise<Question[]> => {
    const response = await api.get(endpoints.assessment.questions(domain));
    return response.data.data;
  };

  const submitAssessment = useMutation({
    mutationFn: async (data: {
      domain: string;
      answers: Record<string, string>;
      timeTaken: number;
    }) => {
      const response = await api.post<{ data: AssessmentResult }>(
        endpoints.assessment.submit,
        data
      );
      return response.data.data;
    },
  });

  const { data: assessmentHistory, isLoading: historyLoading } = useQuery({
    queryKey: ["assessment-history"],
    queryFn: async () => {
      const response = await api.get(endpoints.assessment.history);
      return response.data.data;
    },
  });

  const setAnswer = (questionId: string, answer: string) => {
    setAnswers((prev) => ({ ...prev, [questionId]: answer }));
  };

  const nextQuestion = (total: number) => {
    if (currentQuestion < total - 1) {
      setCurrentQuestion((prev) => prev + 1);
    }
  };

  const prevQuestion = () => {
    if (currentQuestion > 0) {
      setCurrentQuestion((prev) => prev - 1);
    }
  };

  const resetAssessment = () => {
    setCurrentQuestion(0);
    setAnswers({});
    setTimeLeft(0);
  };

  return {
    domains,
    domainsLoading,
    fetchQuestions,
    submitAssessment,
    assessmentHistory,
    historyLoading,
    currentQuestion,
    answers,
    timeLeft,
    setTimeLeft,
    setAnswer,
    nextQuestion,
    prevQuestion,
    resetAssessment,
    isSubmitting: submitAssessment.isPending,
    result: submitAssessment.data,
  };
}
