#!/bin/bash

# Update these variables to match your GCP setup
PROJECT_ID="clinical-bert-api"
REGION="asia-south1"
REPO="bert-api-repo"
IMAGE_NAME="clinical-bert-api"       # <--- recommended to match Cloud Run service
TAG="$(git rev-parse --short HEAD)" # uses current git commit as tag
SERVICE_NAME="clinical-bert-api"    # <--- match your Cloud Run service name

# Uncomment to set project if needed
#gcloud auth login
#gcloud config set project $PROJECT_ID

echo "Building Docker image..."
docker build -t $REGION-docker.pkg.dev/$PROJECT_ID/$REPO/$IMAGE_NAME:$TAG .

echo "Pushing Docker image to Artifact Registry..."
docker push $REGION-docker.pkg.dev/$PROJECT_ID/$REPO/$IMAGE_NAME:$TAG

echo "Deploying to Cloud Run..."
gcloud run deploy $SERVICE_NAME \
  --image $REGION-docker.pkg.dev/$PROJECT_ID/$REPO/$IMAGE_NAME:$TAG \
  --platform managed \
  --region $REGION \
  --allow-unauthenticated

echo "Deployed! Check your Cloud Run dashboard or fetch the URL via:"
echo "gcloud run services describe $SERVICE_NAME --region $REGION --format='value(status.url)'"

echo "Fetching deployed service URL:"
gcloud run services describe $SERVICE_NAME \
  --project $PROJECT_ID \
  --region $REGION \
  --format='value(status.url)'
