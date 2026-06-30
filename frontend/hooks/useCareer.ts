"use client";

import { useMutation, useQuery } from "@tanstack/react-query";
import { api, endpoints } from "@/lib/api";
import type { CareerAnalysis, CareerFormData } from "@/types";

export function useCareer() {
  const analyzeCareer = useMutation({
    mutationFn: async (data: CareerFormData) => {
      const response = await api.post<{ data: CareerAnalysis }>(
        endpoints.career.analyze,
        data
      );
      return response.data.data;
    },
  });

  const { data: careerPaths, isLoading: pathsLoading } = useQuery({
    queryKey: ["career-paths"],
    queryFn: async () => {
      const response = await api.get(endpoints.career.paths);
      return response.data.data;
    },
  });

  const { data: recommendations, isLoading: recLoading } = useQuery({
    queryKey: ["career-recommendations"],
    queryFn: async () => {
      const response = await api.get(endpoints.career.recommendations);
      return response.data.data;
    },
  });

  return {
    analyzeCareer,
    careerPaths,
    pathsLoading,
    recommendations,
    recLoading,
    isAnalyzing: analyzeCareer.isPending,
    analysisResult: analyzeCareer.data,
    analysisError: analyzeCareer.error,
  };
}
