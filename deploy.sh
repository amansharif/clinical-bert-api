#!/bin/bash

# Update these variables to match your GCP setup
PROJECT_ID="your-gcp-project-id"
REGION="asia-south1"
REPO="bert-api-repo"
IMAGE_NAME="clinical-bert-api"
TAG="$(git rev-parse --short HEAD)" # uses current git commit as tag, or set your own tag
SERVICE_NAME="clinical-bert-api"

# Authenticate gcloud (only needed once)
#gcloud auth login
#gcloud config set project $PROJECT_ID

echo "Building Docker image..."
docker build -t $REGION-docker.pkg.dev/$PROJECT_ID/$REPO/$IMAGE_NAME:$TAG .

echo "Pushing Docker image to Artifact Registry..."
docker push $REGION-docker.pkg.dev/$PROJECT_ID/$REPO/$IMAGE_NAME:$TAG

echo "Deploying to Cloud Run..."
gcloud run deploy $IMAGE_NAME \
  --image $REGION-docker.pkg.dev/$PROJECT_ID/$REPO/$IMAGE_NAME:$TAG \
  --platform managed \
  --region $REGION \
  --allow-unauthenticated

echo "Deployed! Check your Cloud Run dashboard or fetch the URL via:"
echo "gcloud run services describe $IMAGE_NAME --region $REGION --format='value(status.url)'"

# Fetch and print service URL
gcloud run services describe $SERVICE_NAME \
  --project $PROJECT_ID \
  --region $REGION \
  --format='value(status.url)'
