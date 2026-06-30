"use client";

import { useMutation, useQuery } from "@tanstack/react-query";
import { api, endpoints } from "@/lib/api";
import type { ResumeAnalysis } from "@/types";
import { useState } from "react";

export function useResume() {
  const [uploadProgress, setUploadProgress] = useState(0);

  const uploadAndAnalyze = useMutation({
    mutationFn: async (file: File) => {
      const formData = new FormData();
      formData.append("resume", file);

      const response = await api.post<{ data: ResumeAnalysis }>(
        endpoints.resume.analyze,
        formData,
        {
          headers: { "Content-Type": "multipart/form-data" },
          onUploadProgress: (progressEvent) => {
            if (progressEvent.total) {
              const progress = Math.round(
                (progressEvent.loaded * 100) / progressEvent.total
              );
              setUploadProgress(progress);
            }
          },
        }
      );
      return response.data.data;
    },
    onSuccess: () => {
      setUploadProgress(0);
    },
  });

  const { data: resumeHistory, isLoading: historyLoading } = useQuery({
    queryKey: ["resume-history"],
    queryFn: async () => {
      const response = await api.get(endpoints.resume.history);
      return response.data.data;
    },
  });

  return {
    uploadAndAnalyze,
    uploadProgress,
    resumeHistory,
    historyLoading,
    isUploading: uploadAndAnalyze.isPending,
    analysisResult: uploadAndAnalyze.data,
    analysisError: uploadAndAnalyze.error,
  };
}
