#!/bin/bash

# Function to check if a command exists
command_exists() {
    command -v "$1" >/dev/null 2>&1
}

# Check if openssl is installed
if ! command_exists openssl; then
    echo "Error: openssl is not installed. Please install openssl and try again."
    exit 1
fi

# Generate a random secret
WEBHOOK_SECRET=$(openssl rand -hex 20)

# Print the secret string
echo "Generated Webhook Secret:"
echo "$WEBHOOK_SECRET"
echo "Use this secret when configuring your GitHub webhook."

# Create the Kubernetes secret YAML file
cat << EOF > webhook-secret.yaml
apiVersion: v1
kind: Secret
metadata:
  name: github-webhook-secret
  namespace: argo-events  # Change this to your desired namespace
type: Opaque
stringData:
  secret: $WEBHOOK_SECRET
EOF

echo "Kubernetes secret YAML file 'webhook-secret.yaml' has been created."
echo "Remember to add 'webhook-secret.yaml' to your .gitignore file."