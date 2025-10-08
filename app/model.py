from transformers import AutoTokenizer, AutoModelForSequenceClassification
import torch

MODEL_NAME = "bvanaken/clinical-assertion-negation-bert"
tokenizer = None
model = None

def load_model():
    global tokenizer, model
    if tokenizer is None or model is None:
        tokenizer = AutoTokenizer.from_pretrained(MODEL_NAME)
        model = AutoModelForSequenceClassification.from_pretrained(MODEL_NAME)
    return tokenizer, model

def predict(sentence):
    tokenizer, model = load_model()
    inputs = tokenizer(sentence, return_tensors="pt", truncation=True)
    with torch.no_grad():
        outputs = model(**inputs)
    pred_idx = int(outputs.logits.argmax(dim=1).item())
    score = float(torch.softmax(outputs.logits, dim=1)[0][pred_idx])
    label = model.config.id2label[pred_idx]
    return label, score
