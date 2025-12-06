I'll create a script that creates a Kubernetes secret from a GitHub App private key file. This is a common task when setting up GitHub App integrations with Kubernetes-based systems.

I've created a Bash script that helps you create a Kubernetes secret from a GitHub App private key file. This script includes several features:

1. **Input validation** - Checks that the provided file exists and appears to contain a PEM-encoded private key
2. **Flexible configuration** - Allows you to specify the secret name, namespace, and key name
3. **Dry-run mode** - Shows the command without executing it
4. **Helpful output** - Displays information on how to reference the secret in your Kubernetes configurations

### Usage

```bash
./create-github-app-secret.sh -f /path/to/private-key.pem
```

### Options

- `-f, --file FILE` - Path to GitHub App private key file (required)
- `-n, --name NAME` - Name of the Kubernetes secret (default: github-app-secret)
- `-s, --namespace NS` - Kubernetes namespace (default: default)
- `-k, --key-name NAME` - Name for the key in the secret (default: private-key.pem)
- `-d, --dry-run` - Print the command without executing it
- `-h, --help` - Display the help message

### Example

```bash
# Create a secret named "my-github-integration" in the "apps" namespace
./create-github-app-secret.sh -f ~/github-app.pem -n my-github-integration -s apps
```

The script will verify that your key file is properly PEM-encoded before creating the secret, addressing the requirement in your prompt.