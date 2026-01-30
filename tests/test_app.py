from fastapi.testclient import TestClient

from app.main import app

client = TestClient(app)


def test_healthcheck():
    resp = client.get("/healthz")
    assert resp.status_code == 200
    data = resp.json()
    assert data["status"] == "ok"


def test_index_page():
    resp = client.get("/")
    assert resp.status_code == 200
    assert "Upload PowerPoint" in resp.text


def test_create_job_api():
    payload = {
        "source_type": "pptx",
        "source_url": None,
        "filename": "demo.pptx",
        "user_email": "test@example.com",
    }
    resp = client.post("/api/jobs", json=payload)
    assert resp.status_code == 200
    data = resp.json()
    assert data["status"] == "queued"
    assert "job_id" in data
    assert isinstance(data["job_id"], str)
