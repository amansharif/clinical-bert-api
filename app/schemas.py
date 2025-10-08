from pydantic import BaseModel
from typing import List

class PredictRequest(BaseModel):
    sentence: str

class PredictResponse(BaseModel):
    label: str
    score: float

class BatchPredictRequest(BaseModel):
    sentences: List[str]

class BatchPredictResponse(BaseModel):
    results: List[PredictResponse]
