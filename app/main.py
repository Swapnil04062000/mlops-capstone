import os

from fastapi import FastAPI
from pydantic import BaseModel

app = FastAPI(title="churn-api")

class Features(BaseModel):
    tenure: float
    monthly_charges: float

@app.get("/health")
def health():
    return {"status": "ok"}

@app.get('/version')
def version():
    return {'version': os.getenv('GIT_SHA', 'dev')}

@app.post("/predict")
def predict(f: Features):
    score = min(1.0, f.monthly_charges / 200 + 1 / (1 + f.tenure))
    return {"churn_probability": round(score, 3)}