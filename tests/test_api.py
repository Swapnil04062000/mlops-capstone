from fastapi.testclient import TestClient

from app.main import app

client = TestClient(app)


def test_health():
    r = client.get('/health')
    assert r.status_code == 200
    assert r.json() == {'status': 'ok'}

def test_version():
    response = client.get("/version")
    assert response.status_code == 200
    assert "version" in response.json()



def test_predict_is_a_probability():
    r = client.post('/predict', json={'tenure': 12, 'monthly_charges': 80})
    assert r.status_code == 200
    p = r.json()['churn_probability']
    assert 0.0 <= p <= 1.0