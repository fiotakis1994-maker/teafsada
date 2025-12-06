# GitHub Project Controller for Kubernetes

This project provides a Kubernetes-native way to manage GitHub repositories, teams, and member permissions using Crossplane. It enables GitOps-driven GitHub organization management with comprehensive team structure creation through a single Kubernetes resource.

## Overview

The GitHubProject controller creates and manages:

- GitHub repositories (with optional template support)
- Team hierarchy (main, software, ops, and business teams)
- Team memberships with role assignments
- Repository permissions for each team

All these resources are created, updated, and deleted in a coordinated manner through a single Kubernetes CustomResource.

## Installation

### Prerequisites

- Kubernetes cluster with Crossplane installed
- Crossplane GitHub provider configured with appropriate credentials

### Installation Steps

1. Apply the CustomResourceDefinition (CRD):

   ```bash
   kubectl apply -f xgithubprojects.yaml
   ```

2. Apply the Composition:

   ```bash
   kubectl apply -f githubprojects-composition.yaml
   ```

3. Ensure the GitHub provider is configured:

   ```bash
   kubectl get providerconfigs.github.upbound.io github-default
   ```

## Usage

### Creating a GitHub Project

Create a GitHub project with teams and members by applying a YAML manifest:

```yaml
apiVersion: github.crossplane.io/v1alpha1
kind: GitHubProject
metadata:
  name: my-awesome-project
spec:
  projectName: my-awesome-project
  description: "A fantastic project managed through Kubernetes"
  visibility: private
  
  # Optional: Use a different template repository, the default is kubeproject-template
  templateRepository:
    owner: my-org
    repository: project-template
    includeAllBranches: true
  
  # Configure team members
  teamMembers:
    # Software engineering team
    software:
      - username: dev1
        role: maintainer
      - username: dev2
        role: member
    
    # Operations team
    ops:
      - username: sre1
        role: maintainer
      - username: sre2
        role: member
    
    # Business/product team
    business:
      - username: pm1
        role: maintainer
      - username: stakeholder1
        role: member
```

### Updating a GitHub Project

To update a project, simply modify the GitHubProject resource and apply the changes:

```bash
kubectl apply -f updated-project.yaml
```

Changes to team members, repository visibility, or description will be automatically propagated to GitHub.

### Deleting a GitHub Project

Delete the project and all associated resources:

```bash
kubectl delete githubproject my-awesome-project
```

This will cleanly delete all resources in the correct order.

## Architecture

### Resource Model

The GitHubProject controller implements a sophisticated resource model that creates and manages:

1. **Repository**: A GitHub repository with configurable visibility and optional template
2. **Team Structure**: 
   - Main team (parent)
   - Software team (for developers)
   - Operations team (for SREs and DevOps)
   - Business team (for product managers and stakeholders)
3. **Team Permissions**:
   - Software team: Maintain permission
   - Ops team: Admin permission
   - Business team: Triage permission
4. **Team Memberships**: With configurable roles (maintainer or member)

### Components

The solution consists of:

1. **CompositeResourceDefinition (XRD)**: Defines the GitHubProject schema
2. **Composition**: Maps the GitHubProject fields to the underlying GitHub provider resources
3. **Function Pipeline**: Orchestrates the creation, update, and deletion of resources

### Deletion Handling

The controller implements a sophisticated deletion strategy to handle GitHub's API behavior:

- **Orphan Policy**: Members resources use an orphan policy to avoid 404 errors during deletion
- **Sequenced Deletion**: Resources are deleted in a precise order through the function-sequencer
- **Cleanup Rules**: Explicit rules ensure dependent resources are deleted in the correct order

## Configuration Options

### GitHub Project Configuration

| Field | Description | Default |
|-------|-------------|---------|
| `projectName` | Name of the GitHub repository and team prefix | (required) |
| `description` | Repository description | "GitHub project created by Crossplane" |
| `visibility` | Repository visibility | "private" |
| `providerConfigRef` | Provider configuration reference | "github-default" |

### Template Repository

| Field | Description | Default |
|-------|-------------|---------|
| `owner` | Owner of the template repository | "novelcore" |
| `repository` | Template repository name | "kubeproject-template" |
| `includeAllBranches` | Whether to include all branches from the template | true |

### Team Configuration

| Field | Description | Default |
|-------|-------------|---------|
| `teamConfiguration.parentTeams.main` | Parent team ID for the main team | "12972099" |

### Team Members

Team members are configured in three categories:

1. `teamMembers.software`: Software engineering team members
2. `teamMembers.ops`: Operations team members
3. `teamMembers.business`: Business/product team members

Each member has:
- `username`: GitHub username
- `role`: Either "maintainer" or "member"

## Troubleshooting

### Common Issues

1. **Stuck Deletions**: If resources get stuck during deletion:
   ```bash
   # Check for resources with a deletion timestamp
   kubectl get members -o custom-columns=NAME:.metadata.name,DELETING:.metadata.deletionTimestamp
   ```

2. **Permission Errors**: If you encounter permission errors:
   - Verify your GitHub token has appropriate permissions
   - Ensure the token has access to the organization

3. **404 Errors**: If you see 404 errors in the resource conditions:
   - This may be expected during deletion due to GitHub's API behavior
   - Check if the parent resource was already deleted

## Best Practices

1. **Resource Naming**: Use consistent naming for projects to avoid confusion
2. **Permissions Management**: Review team permission levels for security
3. **Template Repositories**: Use template repositories for standardized project setup
4. **CI/CD Integration**: Integrate with CI/CD pipelines for automated project provisioning

## Contributing

Contributions are welcome! Please see our contributing guidelines for more information.

## License

[Insert your license information here]