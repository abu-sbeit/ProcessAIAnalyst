from fastapi.testclient import TestClient
from main import app
from pydantic import BaseModel


client = TestClient(app)

def test_health_check():
    response = client.get("/health")
    
    assert response.status_code == 200
    assert response.json() == {"status": "ok", "message": "PAIA is up"}