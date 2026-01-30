from pydantic import BaseSettings


class Settings(BaseSettings):
    project_id: str = "youtube-org-demo"
    region: str = "us-central1"
    bucket_name: str = "youtube-org-demo-ppt-to-video"

    # Future: service URLs, Firestore configs, etc.

    class Config:
        env_prefix = "PPT2VID_"


settings = Settings()
