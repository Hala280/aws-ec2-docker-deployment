#!/bin/bash

echo "Starting Deployment Process..."

echo "1. Building the Docker image..."
docker build -t my-devops-app .

echo "2. Removing old container (if exists)..."
docker rm -f prod-app || true

echo "3. Running the new container on the host network..."
docker run -d --network host --name prod-app my-devops-app

echo "Deployment Successful! Current running containers:"
docker ps