#!/bin/bash

# Configuration - modify these values
PEM_PATH="argocd/configs/kubecore-github-agent.2025-04-12.private-key.pem"
APP_ID="990334"
INSTALLATION_ID="54584049"
GITHUB_ORG="novelcore"
REPO_NAME="dummy-ops"  # Add specific repo name
PROJECT="kubecore-sys"  # Add project name
SECRET_NAME="github-app-repo-creds"
NAMESPACE="argocd"

# Check if the PEM file exists
if [ ! -f "$PEM_PATH" ]; then
  echo "Error: PEM file not found at $PEM_PATH"
  exit 1
fi

# Base64 encode values (this is required for 'data' field in Kubernetes secrets)
# We strip newlines from the base64 output to ensure it's a single line
PEM_CONTENT_BASE64=$(cat "$PEM_PATH" | base64 | tr -d '\n')
APP_ID_BASE64=$(echo -n "$APP_ID" | base64 | tr -d '\n')
INSTALLATION_ID_BASE64=$(echo -n "$INSTALLATION_ID" | base64 | tr -d '\n')
URL_BASE64=$(echo -n "https://github.com/${GITHUB_ORG}" | base64 | tr -d '\n')
TYPE_BASE64=$(echo -n "git" | base64 | tr -d '\n')
PROJECT_BASE64=$(echo -n "$PROJECT" | base64 | tr -d '\n')
cd argocd/configs/
# Create the secret YAML file with base64 encoded values in the 'data' field
cat > github-app-creds-template.yaml <<EOF
apiVersion: v1
kind: Secret
metadata:
  name: ${SECRET_NAME}
  namespace: ${NAMESPACE}
  labels:
    app.kubernetes.io/managed-by: kubecore
    argocd.argoproj.io/secret-type: repo-creds
  annotations:
    managed-by: argocd.argoproj.io
type: Opaque
data:
  githubAppID: ${APP_ID_BASE64}
  githubAppInstallationID: ${INSTALLATION_ID_BASE64}
  githubAppPrivateKey: ${PEM_CONTENT_BASE64}
  project: ${PROJECT_BASE64}
  type: ${TYPE_BASE64}
  url: ${URL_BASE64}
EOF
cd ../..

echo "Secret YAML file created: github-app-creds-template.yaml"
echo "You can apply this secret with: kubectl apply -f github-app-creds-template.yaml"