import pytest
from app.model import predict

def test_prediction_label():
    label, score = predict("The patient denies chest pain.")
    assert label == "ABSENT"
    assert isinstance(score, float)
