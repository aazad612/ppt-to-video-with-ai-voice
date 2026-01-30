from uuid import uuid4

from fastapi import APIRouter
from pydantic import BaseModel


router = APIRouter(prefix="/api", tags=["api"])


class CreateJobRequest(BaseModel):
    source_type: str  # "pptx" or "gslides"
    source_url: str | None = None
    filename: str | None = None
    user_email: str | None = None


class JobStatusResponse(BaseModel):
    job_id: str
    status: str
    message: str | None = None


@router.post("/jobs", response_model=JobStatusResponse)
async def create_job(body: CreateJobRequest):
    # TODO: validate, store job in Firestore, enqueue processing
    job_id = str(uuid4())
    return JobStatusResponse(
        job_id=job_id,
        status="queued",
        message="Job created (stub). Wire this to Firestore and Cloud Tasks.",
    )


@router.get("/jobs/{job_id}", response_model=JobStatusResponse)
async def get_job(job_id: str):
    # TODO: fetch status from Firestore
    return JobStatusResponse(
        job_id=job_id,
        status="processing",
        message="Stub status. Replace with real Firestore-backed data.",
    )
