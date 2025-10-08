from fastapi import FastAPI
from app.model import predict
from app.schemas import PredictRequest, PredictResponse, BatchPredictRequest, BatchPredictResponse

app = FastAPI()

@app.get("/health")
def health():
    return {"status": "ok"}

@app.post("/predict", response_model=PredictResponse)
def predict_endpoint(request: PredictRequest):
    label, score = predict(request.sentence)
    return PredictResponse(label=label, score=score)

@app.post("/predict_batch", response_model=BatchPredictResponse)
def batch_predict_endpoint(request: BatchPredictRequest):
    results = [PredictResponse(label=l, score=s) for l, s in map(predict, request.sentences)]
    return BatchPredictResponse(results=results)
