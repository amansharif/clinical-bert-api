# Clinical BERT Real-Time Inference API

## Overview
Deploy a Hugging Face `bvanaken/clinical-assertion-negation-bert` model for clinical sentence classification as a real-time REST API on GCP Cloud Run.

## Features

- FastAPI backend (containerized)
- `/predict` and `/predict_batch` endpoints
- Health check `/health`
- Automated CI/CD via GitHub Actions
- Dockerized and cloud native
- Batch inference (optional)
- Auto deploy on push/tag

## API Reference

### Health Check
`GET /health`
- Returns: `{"status": "ok"}`

### Predict
`POST /predict`
- Input: `{"sentence": "The patient denies chest pain."}`
- Output: `{"label": "ABSENT", "score": 0.98}`

### Batch Predict
`POST /predict_batch`
- Input: `{"sentences": ["..."]}`
- Output: `{"results": [{"label": "...", "score": ...}, ...]}`

## Local Setup

1. git clone ...
2. cd clinical-bert-api
3. python3 -m venv venv
4. source venv/bin/activate
5. pip install -r requirements.txt
6. uvicorn app.main:app --reload
7. Test endpoints locally with `curl` or through Swagger UI at `/docs`.

## Docker

`docker build -t clinical-bert-api .`

`docker run -p 8000:8000 clinical-bert-api`


## Cloud Deployment (GCP Cloud Run)

- Push Docker image to Artifact Registry
- Deploy to Cloud Run (commands in deploy.sh)
- Set up IAM, API keys, enable Cloud Run and Artifact Registry

## CI/CD

- CI: Lint + test all PRs and pushes
- CD: Build & auto-deploy on main branch and tags.

## Known Issues/Tradeoffs

- Inference times can be slower on CPU (use Cloud Run’s standard instance unless scaling up)
- Model and API auto-loads & caches at startup

## License/Contact

MIT License.  
For queries, contact [sharifulakhter734@gmail.com] 
