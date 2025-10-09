# Clinical BERT Real-Time Inference API

## Project Overview

A production-ready REST API for clinical assertion/negation detection using the Hugging Face `bvanaken/clinical-assertion-negation-bert` model. The API is containerized with FastAPI, offers real-time single and batch inference, and is deployed on **Google Cloud Run** with fully automated CI/CD via GitHub Actions.

---

## Features

- **FastAPI** backend (Dockerized for reproducibility)
- Endpoints:
  - `/predict` (single sentence classification)
  - `/predict_batch` (batch classification)
  - `/health` (readiness probe)
- **Automated CI/CD** (build, push, and deploy on every commit to main)
- **GCP Cloud Run** deployment for scalable and secure inference
- **Batch inference** support for high-throughput use cases
- **Swagger/OpenAPI** docs at `/docs`
- Infra-as-code: all deploy configs and workflows included

---

## API Reference

### Health Check

- **GET** `/health`
  - Output:  
    ```
    {"status": "ok"}
    ```

### Predict (Single)

- **POST** `/predict`
  - Input:  
    ```
    {"sentence": "The patient denies chest pain."}
    ```
  - Output:  
    ```
    {"label": "ABSENT", "score": 0.98}
    ```

### Predict (Batch)

- **POST** `/predict_batch`
  - Input:  
    ```
    {"sentences": ["The patient denies chest pain.", "No fever or cough present."]}
    ```
  - Output:  
    ```
    {"results": [{"label": "ABSENT", "score": 0.98}, {"label": "ABSENT", "score": 0.96}]}
    ```

---

## Live API (Cloud Run)

- **Deployed API URL:**  [https://clinical-bert-api-568724560321.asia-south1.run.app](https://clinical-bert-api-568724560321.asia-south1.run.app)

---

## Quickstart: Local Development

1. **Clone the repository:**
   ```
   git clone https://github.com/amansharif/clinical-bert-api.git
   cd clinical-bert-api
   ```

2. **Create and activate a Python virtual environment:**
   ```
   python3 -m venv venv
   source venv/bin/activate
   ```

3. **Install requirements:**
   ```
   pip install -r requirements.txt
   ```

4. **Run the API locally:**
   ```
   uvicorn app.main:app --reload
   ```

5. **Access Swagger UI:**  
   `http://127.0.0.1:8000/docs`

---

## Docker Usage

- **Build:**  
  `docker build -t clinical-bert-api .`
- **Run:**  
  `docker run -p 8000:8000 clinical-bert-api`
- **Test:**  
  Access [http://localhost:8000/docs](http://localhost:8000/docs) or use curl/Python (see below).

---

## Deploying to GCP Cloud Run

_All automation is included in `.github/workflows`._

1. **Configure GCP Artifact Registry:** (see `deploy.sh` or CI/CD yaml for commands)

2. **Automated Workflow:**  
   - On every push to `main`, Docker image is built and pushed to Artifact Registry, and deployed to Cloud Run.

3. **Manual Deploy:**  
   - You can also run `deploy.sh` for manual Docker build, push, and deploy.

_For detailed setup, see comments in the workflow files and `deploy.sh`._

---

## Example: Using the API from Python

```
import requests

API_URL = "https://<your-cloud-run-url>/predict"
data = {"sentence": "The patient denies chest pain."}
resp = requests.post(API_URL, json=data)
print(resp.json())

# For batch inference
batch_url = "https://<your-cloud-run-url>/predict_batch"
resp = requests.post(batch_url, json={"sentences": [
    "No fever present.",
    "Patient has no complaints."
]})
print(resp.json())
```

---

## Known Issues & Tradeoffs

- **Cold start**: There may be brief delays for the first request after a deployment or period of inactivity (Cloud Run cold start).
- **CPU inference**: Single-threaded and optimized for individual or small batch requests unless otherwise specified.
- **Model download**: Initial container startup may be slow as the model downloads from Hugging Face (first run).
- **Authentication**: API is public unless authentication middleware is added—secure as needed for production.

---

## License & Contact

MIT License.

Questions?  
Email: [sharifulakhter734@gmail.com](mailto:sharifulakhter734@gmail.com)

---