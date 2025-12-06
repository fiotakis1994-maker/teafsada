#!/bin/bash
# Script to create a Kubernetes secret from a GitHub App private key file

# Default values
SECRET_NAME="github-app-secret"
KEY_FILE=""
NAMESPACE="default"
KEY_NAME="private-key.pem"
DRY_RUN=false

# Function to display usage information
usage() {
  echo "Usage: $0 [options]"
  echo "Options:"
  echo "  -f, --file FILE      Path to GitHub App private key file (required)"
  echo "  -n, --name NAME      Name of the Kubernetes secret (default: github-app-secret)"
  echo "  -s, --namespace NS   Kubernetes namespace (default: default)"
  echo "  -k, --key-name NAME  Name for the key in the secret (default: private-key.pem)"
  echo "  -d, --dry-run        Print the command without executing it"
  echo "  -h, --help           Display this help message"
  exit 1
}

# Parse command line arguments
while [[ $# -gt 0 ]]; do
  case "$1" in
    -f|--file)
      KEY_FILE="$2"
      shift 2
      ;;
    -n|--name)
      SECRET_NAME="$2"
      shift 2
      ;;
    -s|--namespace)
      NAMESPACE="$2"
      shift 2
      ;;
    -k|--key-name)
      KEY_NAME="$2"
      shift 2
      ;;
    -d|--dry-run)
      DRY_RUN=true
      shift
      ;;
    -h|--help)
      usage
      ;;
    *)
      echo "Unknown option: $1"
      usage
      ;;
  esac
done

# Check if key file is specified
if [[ -z "$KEY_FILE" ]]; then
  echo "Error: GitHub App private key file (-f, --file) is required"
  usage
fi

# Check if key file exists
if [[ ! -f "$KEY_FILE" ]]; then
  echo "Error: GitHub App private key file '$KEY_FILE' does not exist"
  exit 1
fi

# Validate that the key file is in PEM format (contains BEGIN and END markers)
if ! grep -q "BEGIN.*PRIVATE KEY" "$KEY_FILE"; then
  echo "Error: The file does not appear to be a valid PEM encoded private key"
  echo "Key must be a PEM encoded PKCS1 or PKCS8 key"
  exit 1
fi

# Construct the kubectl command
# Construct the kubectl command with output options
if [[ "$DRY_RUN" = true ]]; then
  # Add --dry-run=client -o yaml to see what would be created without applying
  KUBECTL_CMD="kubectl create secret generic \"$SECRET_NAME\" --from-file=\"$KEY_NAME\"=\"$KEY_FILE\" --namespace=\"$NAMESPACE\" --dry-run=client -o yaml"
  
  echo "Dry run mode. Showing what would be created without applying to cluster:"
  # Execute the command to show the YAML output
  eval "$KUBECTL_CMD"
  
  echo ""
  echo "You can apply this configuration with:"
  echo "kubectl apply -f <filename.yaml>"
else
  # Regular command for actual creation
  KUBECTL_CMD="kubectl create secret generic \"$SECRET_NAME\" --from-file=\"$KEY_NAME\"=\"$KEY_FILE\" --namespace=\"$NAMESPACE\""
  
  echo "Creating Kubernetes secret '$SECRET_NAME' in namespace '$NAMESPACE'..."
  # Execute the command
  eval "$KUBECTL_CMD"
  
  # Check if the secret was created successfully
  if [[ $? -eq 0 ]]; then
    echo "Secret created successfully!"
    echo "You can reference this key in your Kubernetes configurations as:"
    echo "  secretKeyRef:"
    echo "    name: $SECRET_NAME"
    echo "    key: $KEY_NAME"
  else
    echo "Failed to create secret."
  fi
fi