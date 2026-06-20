#!/usr/bin/env bash
set -euo pipefail

# build.sh - clean, build, docker build and push
# Usage:
#    ./build.sh

IMAGE="robertp22/authserver"
TAG="0.0.1"
FULL_IMAGE="$IMAGE:$TAG"

echo "Cleaning and building project (Maven)..."
mvn clean package

if [ $? -ne 0 ]; then
  echo "Maven build failed" >&2
  exit 1
fi

echo "Building Docker image $FULL_IMAGE..."
docker compose build

if [ $? -ne 0 ]; then
  echo "Docker build failed" >&2
  exit 1
fi

echo "Pushing image $FULL_IMAGE ..."
docker push "$FULL_IMAGE"

if [ $? -ne 0 ]; then
  echo "Docker push failed" >&2
  exit 1
fi

echo "Build and push completed successfully"
