from uuid import uuid4

from fastapi import APIRouter, Request, UploadFile, Form
from fastapi.responses import HTMLResponse
from fastapi.templating import Jinja2Templates

templates = Jinja2Templates(directory="app/templates")

router = APIRouter(tags=["web"])


@router.get("/", response_class=HTMLResponse)
async def index(request: Request):
    return templates.TemplateResponse(
        "index.html",
        {
            "request": request,
        },
    )


@router.post("/upload", response_class=HTMLResponse)
async def upload_ppt(
    request: Request,
    file: UploadFile,
    email: str = Form(""),
):
    # TODO: store file in GCS, enqueue Cloud Tasks job, persist in Firestore.
    job_id = str(uuid4())

    return templates.TemplateResponse(
        "job_submitted.html",
        {
            "request": request,
            "job_id": job_id,
            "email": email,
            "filename": file.filename,
        },
    )
