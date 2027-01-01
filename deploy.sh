#!/bin/bash
set -e
IMAGE=${1:?Usage: ./deploy.sh <dockerhub-user>/myweb:<version>}
export IMAGE
envsubst '${IMAGE}' < deployment.yaml | kubectl apply -f -
kubectl rollout status deployment/web --timeout=90s
kubectl get pods
