#!/bin/bash
set -e

# -------- CONFIG --------
DEPLOYMENT_FILE="K8_Spec/sample.deployment.yaml"
IMAGE_NAME="akshackathonacr1.azurecr.io/sampleapp"
IMAGE_TAG="${IMAGE_TAG:-latest}"   # Azure DevOps fallback
GIT_BRANCH="${GIT_BRANCH:-main}"
# ------------------------

echo "Updating image to ${IMAGE_NAME}:${IMAGE_TAG}"

# Update image in deployment.yaml
sed -i "s|image: .*|image: ${IMAGE_NAME}:${IMAGE_TAG}|g" ${DEPLOYMENT_FILE}

echo "Updated deployment file:"
cat ${DEPLOYMENT_FILE}

# Git commit & push
git config user.email "vishal.thakur@leahai.com"
git config user.name "vishal.thakur"

git checkout -B ${GIT_BRANCH}
git add ${DEPLOYMENT_FILE}
git commit -m "chore: update image to ${IMAGE_TAG}"
git push -u origin ${GIT_BRANCH} 

echo "✅ Deployment file updated and pushed successfully"
