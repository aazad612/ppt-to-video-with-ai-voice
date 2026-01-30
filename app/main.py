from fastapi import FastAPI
from fastapi.templating import Jinja2Templates

from app.routes import web, api

app = FastAPI(
    title="PPT to Video with AI Voice",
    description="Convert PowerPoint / Google Slides into narrated videos using GCP + OpenAI.",
    version="0.1.0",
)

# Templates (FastAPI will look under this directory path)
templates = Jinja2Templates(directory="app/templates")

# Routers
app.include_router(web.router)
app.include_router(api.router)


@app.get("/healthz", tags=["health"])
async def healthcheck():
    return {"status": "ok"}
