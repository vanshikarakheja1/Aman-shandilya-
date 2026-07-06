"use client";

import { useState } from "react";
import { motion, AnimatePresence } from "framer-motion";

type AnalysisResult = {
  ats_score: number;
  grammar_suggestions: string[];
  missing_skills: string[];
  career_suggestions: string[];
  strengths: string[];
  feedback_summary: string;
};

export default function ResumeAnalyzerPage() {
  const [file, setFile] = useState<File | null>(null);
  const [isAnalyzing, setIsAnalyzing] = useState(false);
  const [result, setResult] = useState<AnalysisResult | null>(null);

  const handleFileChange = (e: React.ChangeEvent<HTMLInputElement>) => {
    if (e.target.files && e.target.files[0]) {
      setFile(e.target.files[0]);
    }
  };

  const handleAnalyze = async () => {
    if (!file) return;
    
    setIsAnalyzing(true);
    setResult(null);
    
    const formData = new FormData();
    formData.append("file", file);

    try {
      const response = await fetch("/api/resume", {
        method: "POST",
        body: formData,
      });

      if (!response.ok) throw new Error("Analysis failed");
      const data = await response.json();
      setResult(data);
    } catch (error: unknown) {
      console.error(error);
      let msg = "Failed to analyze resume. Make sure the backend server is running on port 8000.";
      if (error instanceof Error) msg = error.message;
      alert(msg);
    } finally {
      setIsAnalyzing(false);
    }
  };

  return (
    <div className="flex-1 flex flex-col items-center p-4 md:p-8 max-w-5xl mx-auto w-full">
      
      <motion.div 
        initial={{ opacity: 0, y: 20 }}
        animate={{ opacity: 1, y: 0 }}
        className="text-center mb-12"
      >
        <h1 className="text-4xl md:text-5xl font-bold mb-4 text-white">AI Resume Analyzer</h1>
        <p className="text-slate-400 text-lg">Upload your PDF resume to get an instant ATS score and expert feedback.</p>
      </motion.div>

      <div className="w-full grid grid-cols-1 md:grid-cols-2 gap-8">
        
        {/* Upload Section */}
        <motion.div 
          initial={{ opacity: 0, x: -20 }}
          animate={{ opacity: 1, x: 0 }}
          className="bg-slate-900 border border-slate-800 rounded-3xl p-8 shadow-2xl flex flex-col items-center justify-center min-h-[400px]"
        >
          <div className="w-24 h-24 mb-6 rounded-full bg-slate-800 flex items-center justify-center border-2 border-dashed border-indigo-500/50">
            <svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" strokeWidth={1.5} stroke="currentColor" className="w-10 h-10 text-indigo-400">
              <path strokeLinecap="round" strokeLinejoin="round" d="M19.5 14.25v-2.625a3.375 3.375 0 00-3.375-3.375h-1.5A1.125 1.125 0 0113.5 7.125v-1.5a3.375 3.375 0 00-3.375-3.375H8.25m3.75 9v6m3-3H9m1.5-12H5.625c-.621 0-1.125.504-1.125 1.125v17.25c0 .621.504 1.125 1.125 1.125h12.75c.621 0 1.125-.504 1.125-1.125V11.25a9 9 0 00-9-9z" />
            </svg>
          </div>
          
          <label className="cursor-pointer px-6 py-3 bg-indigo-600 hover:bg-indigo-500 transition-colors text-white rounded-full font-semibold shadow-lg shadow-indigo-500/30">
            Select PDF Resume
            <input type="file" accept=".pdf" className="hidden" onChange={handleFileChange} />
          </label>
          
          {file && (
            <p className="mt-4 text-emerald-400 font-medium bg-emerald-400/10 px-4 py-2 rounded-full border border-emerald-400/20">
              {file.name}
            </p>
          )}

          <button 
            onClick={handleAnalyze}
            disabled={!file || isAnalyzing}
            className="mt-8 w-full py-4 bg-slate-800 hover:bg-slate-700 disabled:opacity-50 text-white rounded-2xl font-bold transition-all border border-slate-700"
          >
            {isAnalyzing ? (
              <span className="flex items-center justify-center gap-2">
                <div className="w-5 h-5 border-2 border-white border-t-transparent rounded-full animate-spin" />
                Analyzing with Groq AI...
              </span>
            ) : "Analyze Now"}
          </button>
        </motion.div>

        {/* Results Section */}
        <AnimatePresence mode="wait">
          {result ? (
            <motion.div
              key="result"
              initial={{ opacity: 0, x: 20 }}
              animate={{ opacity: 1, x: 0 }}
              className="bg-slate-900 border border-slate-800 rounded-3xl p-8 shadow-2xl overflow-y-auto max-h-[600px] custom-scrollbar space-y-6"
            >
              <div className="flex items-center justify-between p-6 bg-slate-950 rounded-2xl border border-slate-800">
                <div>
                  <h3 className="text-xl font-bold text-white mb-1">ATS Match Score</h3>
                  <p className="text-slate-400 text-sm">Based on industry standards</p>
                </div>
                <div className="w-24 h-24 rounded-full border-8 border-indigo-500 flex items-center justify-center shadow-[0_0_30px_rgba(79,70,229,0.3)] bg-slate-900">
                  <span className="text-3xl font-extrabold text-white">{result.ats_score}</span>
                </div>
              </div>

              <div className="space-y-2">
                <h4 className="font-semibold text-indigo-400 flex items-center gap-2">
                  <span className="w-2 h-2 bg-indigo-500 rounded-full" /> Overall Summary
                </h4>
                <p className="text-slate-300 bg-slate-800/50 p-4 rounded-xl border border-slate-800">{result.feedback_summary}</p>
              </div>

              <div className="grid grid-cols-1 sm:grid-cols-2 gap-4">
                <div className="space-y-2">
                  <h4 className="font-semibold text-emerald-400">✅ Key Strengths</h4>
                  <ul className="list-disc pl-5 space-y-1 text-slate-300 text-sm">
                    {result.strengths.map((s, i) => <li key={i}>{s}</li>)}
                  </ul>
                </div>
                <div className="space-y-2">
                  <h4 className="font-semibold text-amber-400">⚠️ Missing Skills</h4>
                  <ul className="list-disc pl-5 space-y-1 text-slate-300 text-sm">
                    {result.missing_skills.map((s, i) => <li key={i}>{s}</li>)}
                  </ul>
                </div>
              </div>

              <div className="space-y-2">
                <h4 className="font-semibold text-cyan-400">💡 Career Suggestions</h4>
                <ul className="list-disc pl-5 space-y-1 text-slate-300 text-sm">
                  {result.career_suggestions.map((s, i) => <li key={i}>{s}</li>)}
                </ul>
              </div>
            </motion.div>
          ) : (
            <motion.div 
              key="placeholder"
              initial={{ opacity: 0 }}
              animate={{ opacity: 1 }}
              className="bg-slate-900/50 border border-slate-800 border-dashed rounded-3xl p-8 flex items-center justify-center"
            >
              <div className="text-center text-slate-500">
                <div className="text-6xl mb-4">✨</div>
                <p>Upload a resume to see AI analysis here.</p>
              </div>
            </motion.div>
          )}
        </AnimatePresence>

      </div>
    </div>
  );
}
