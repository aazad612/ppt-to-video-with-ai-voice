from uuid import uuid4


def create_job_stub(
    *,
    source_type: str,
    source_url: str | None,
    filename: str | None,
    user_email: str | None,
) -> str:
    """Stub for job creation. Will later:
    - Store metadata in Firestore
    - Upload file to GCS
    - Enqueue Cloud Tasks / PubSub
    """
    return str(uuid4())
