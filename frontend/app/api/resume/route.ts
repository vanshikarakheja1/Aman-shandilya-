import { NextRequest, NextResponse } from "next/server";

const BACKEND_URL = process.env.NEXT_PUBLIC_API_URL || "http://localhost:8000";

export async function POST(req: NextRequest) {
  try {
    const formData = await req.formData();
    const file = formData.get("file") as File;

    if (!file) {
      return NextResponse.json({ error: "No file provided." }, { status: 400 });
    }

    if (!file.name.toLowerCase().endsWith(".pdf")) {
      return NextResponse.json(
        { error: "Only PDF files are supported." },
        { status: 400 }
      );
    }

    // Forward the file to the FastAPI backend
    const backendForm = new FormData();
    backendForm.append("file", file, file.name);

    const backendResponse = await fetch(`${BACKEND_URL}/api/v1/resume/analyze`, {
      method: "POST",
      body: backendForm,
    });

    if (!backendResponse.ok) {
      const errText = await backendResponse.text();
      console.error("Backend resume error:", errText);
      return NextResponse.json(
        { error: "Failed to analyze resume. Please try again." },
        { status: backendResponse.status }
      );
    }

    const data = await backendResponse.json();
    return NextResponse.json(data);
  } catch (error) {
    console.error("Resume analysis error:", error);
    return NextResponse.json(
      { error: "Failed to analyze resume." },
      { status: 500 }
    );
  }
}

