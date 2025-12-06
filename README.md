# Kubeproject Template

> **A comprehensive Kubernetes-native project template for modern GitOps-driven software development**

This template provides a complete foundation for building cloud-native software projects using the Kubecore platform. It integrates GitOps workflows, Crossplane compositions, and advanced CI/CD pipelines to streamline development from code to production.

## 🏗️ Architecture Overview

```
┌─────────────────┐  ┌─────────────────┐  ┌─────────────────┐
│   Source Code   │  │  GitOps Repo    │  │  Infrastructure │
│   Repositories  │  │ (This Template) │  │   (Crossplane)  │
├─────────────────┤  ├─────────────────┤  ├─────────────────┤
│ • Go/Python/C#  │  │ • Kubeapps      │  │ • AWS EKS       │
│ • React/TS      │  │ • Kubenvs       │  │ • GitHub Mgmt   │
│ • CI/CD Actions │  │ • Kubelines     │  │ • Dependencies  │
│ • Testing       │  │ • XRDs          │  │ • Monitoring    │
└─────────────────┘  └─────────────────┘  └─────────────────┘
        │                      │                      │
        └──────────────────────┼──────────────────────┘
                               │
                    ┌─────────────────┐
                    │   Kubernetes    │
                    │    Cluster      │
                    │ • ArgoCD        │
                    │ • Argo Rollouts │
                    │ • Monitoring    │
                    └─────────────────┘
```

## 📁 Project Structure

### Core Components

| Directory | Purpose | Description |
|-----------|---------|-------------|
| **`.github/`** | CI/CD Workflows | GitHub Actions for automated testing, building, and deployment |
| **`kubeapps/`** | Applications | Kubernetes application definitions with Argo Rollouts |
| **`kubenvs/`** | Environments | Environment-specific configurations (dev, staging, prod) |
| **`kubelines/`** | Pipelines | CI/CD pipeline definitions and steps |
| **`kubetools/`** | Tooling | Kubernetes tools and system configurations |
| **`xrds/`** | Compositions | Crossplane Composite Resource Definitions |
| **`root/`** | Foundation | Core CRDs, Argo configurations, and project backbone |
| **`examples/`** | Templates | Example configurations and usage patterns |
| **`info/`** | Documentation | Setup scripts and configuration guides |

## 🚀 Quick Start

### Prerequisites

- **Kubernetes cluster** with ArgoCD and Crossplane installed
- **GitHub repository** with appropriate permissions
- **Cloud provider account** (AWS recommended)
- **kubectl** and **kustomize** CLI tools

### 1. Initialize Your Project

```bash
# Clone this template
git clone <template-url> my-kubeproject
cd my-kubeproject

# Update project name and configurations
find . -name "*.yaml" -exec sed -i 's/{{\.ProjectName}}/my-project/g' {} \;
```

### 2. Configure GitHub Integration

```bash
# Set up GitHub webhook secrets
./info/webhook-secret.sh

# Configure promoter secrets for environment promotion
cd info/promoter-secret && ./setup.sh
```

### 3. Deploy Infrastructure

```bash
# Apply Crossplane compositions
kubectl apply -k xrds/

# Deploy ArgoCD applications
kubectl apply -k root/
```

## 🔧 Key Features

### 🔄 Advanced CI/CD Pipeline

Our GitHub Actions workflows provide:

- **Preview Environments**: Automatic environment creation for pull requests
- **Progressive Deployment**: Dev → Staging → Production promotion pipeline
- **Automated Testing**: Comprehensive testing at each stage
- **Security Scanning**: Vulnerability assessment and compliance checks
- **Release Management**: Semantic versioning and automated releases

**Available Workflows:**
- `dev-release-promote.yml` - Promotes releases to development
- `stage-release-promote.yml` - Promotes releases to staging  
- `prod-release-promote.yml` - Promotes releases to production
- `promotions-pr-decorator.yaml` - Automated PR decoration with deployment status

### 📦 Application Management (Kubeapps)

**Structure:**
```
kubeapps/
├── rollouts-demo/          # Argo Rollouts demonstration
│   ├── base/              # Base application configuration
│   ├── schema/            # Application schema definitions
│   └── overlays/          # Environment-specific overlays
└── kubeapp-python-rc-demo/ # Python application example
```

**Features:**
- **Argo Rollouts integration** for blue-green and canary deployments
- **Schema validation** for application configurations
- **Multi-environment support** with Kustomize overlays
- **Automated scaling** and health monitoring

### 🌍 Environment Management (Kubenvs)

**Available Environments:**
- **`base/`** - Foundation environment configuration
- **`preview/`** - Dynamic preview environments for PRs
- **`system/`** - System-level environment settings
- **`overlays/`** - Environment-specific customizations

**Capabilities:**
- **Dynamic environment provisioning** for feature branches
- **Resource quotas and limits** per environment
- **Network policies** and security configurations
- **Monitoring and logging** integration

### 🏗️ Infrastructure as Code (XRDs)

**Crossplane Compositions:**

```
xrds/
├── cloud/              # Cloud provider resources
├── github/             # GitHub organization management  
├── dependencies/       # Required dependencies and functions
└── kustomization.yaml  # Composition orchestration
```

**GitHub Project Management:**
- **Repository creation** with template support
- **Team hierarchy management** (software, ops, business teams)
- **Automated permissions** and member assignments
- **Branch protection rules** and security policies

**Cloud Infrastructure:**
- **AWS EKS clusters** with auto-scaling
- **AZURE AKS clusters** with auto-scaling
- **SCALEWAY Kapsule clusters** with auto-scaling
- **Manged microk8s clusters** with auto-scaling
- **Networking and security** configurations
- **Storage and database** provisioning
- **Monitoring stack** deployment

### 🔄 Pipeline Orchestration (Kubelines)

**Components:**
- **`steps/`** - Reusable pipeline steps and templates
- **`workflows/`** - Complex workflow orchestrations
- **Schema validation** for pipeline definitions
- **Integration hooks** for external systems

## 📋 Environment Configuration

### Base Environment Setup

The base environment provides foundation configurations:

```yaml
# kubenvs/base/kubeapps.yaml
apiVersion: kustomize.config.k8s.io/v1beta1
kind: Kustomization
resources:
  - ../../kubeapps/rollouts-demo/base
  - ../../kubeapps/kubeapp-python-rc-demo/base
```

### Preview Environment Features

- **Automatic provisioning** on PR creation
- **Dynamic DNS** and ingress configuration  
- **Resource cleanup** on PR closure
- **Integration testing** environment
- **Performance monitoring** and alerting

## 🛠️ Developer Experience

### Local Development

```bash
# Set up local environment
kubectl apply -k kubenvs/base/

# Deploy applications locally
kubectl apply -k kubeapps/rollouts-demo/overlays/dev/

# Monitor deployment
kubectl get rollouts -w
```

### Testing Strategy

- **Unit Testing**: Integrated into source repositories
- **Integration Testing**: Preview environment validation
- **End-to-End Testing**: Production-like testing scenarios
- **Security Testing**: Automated vulnerability scanning
- **Performance Testing**: Load testing in staging environments

### Monitoring and Observability

- **Application metrics** via Prometheus
- **Centralized logging** with structured formats
- **Distributed tracing** for microservices
- **Custom dashboards** and alerting rules
- **SLA monitoring** and reporting

## 🔐 Security and Compliance

### Security Features

- **RBAC policies** for team-based access control
- **Network policies** for service isolation
- **Secrets management** with external secret operators
- **Image scanning** and vulnerability assessment
- **Compliance reporting** and audit trails

### Best Practices

- **Least privilege access** for all components
- **Regular security updates** through automated pipelines
- **Encrypted communications** between all services
- **Backup and disaster recovery** procedures
- **Incident response** workflows

## 🏢 Business Integration

### GitHub Project Dashboards

- **Project visibility** across teams and stakeholders
- **Progress tracking** with automated updates
- **Release planning** and milestone management
- **Issue tracking** integration with development workflow

### Release Management

- **Semantic versioning** with automated changelog generation
- **Feature flagging** for controlled rollouts
- **Rollback capabilities** with one-click reversion
- **Release approval** workflows for production deployments

### Standardization

- **Consistent project structure** across all repositories
- **Shared CI/CD templates** for rapid onboarding
- **Common tooling** and development practices
- **Documentation standards** and templates

## 🚀 Advanced Usage

### Custom Compositions

Create custom Crossplane compositions for your infrastructure needs:

```yaml
# xrds/custom/my-composition.yaml
apiVersion: apiextensions.crossplane.io/v1
kind: Composition
metadata:
  name: my-custom-resource
spec:
  # Your custom composition logic
```

### Multi-Cloud Deployments

Extend the template for multi-cloud scenarios:

```bash
# Add additional cloud providers
kubectl apply -k xrds/cloud/azure/
kubectl apply -k xrds/cloud/gcp/
```

### Advanced Monitoring

Configure custom monitoring solutions:

```yaml
# kubenvs/overlays/prod/monitoring.yaml
apiVersion: v1
kind: ConfigMap
metadata:
  name: monitoring-config
data:
  # Custom monitoring configuration
```

## 🤝 Contributing

### Adding New Applications

1. Create application structure in `kubeapps/`
2. Add base configuration and overlays
3. Update environment kustomizations
4. Add CI/CD workflow integration

### Extending XRDs

1. Define new composition in `xrds/`
2. Add dependencies if required
3. Update kustomization files
4. Document usage and examples

### Improving Workflows

1. Modify GitHub Actions in `.github/workflows/`
2. Test in preview environment
3. Update documentation
4. Submit pull request for review

## 📚 Additional Resources

- **[Workflow Documentation](.github/workflows/README.md)** - Detailed CI/CD pipeline documentation
- **[GitHub Project Management](xrds/github/project/README.md)** - GitHub integration guide
- **[Root Configuration](root/README.md)** - Core project setup guide
- **[Kubecore Platform Documentation](https://github.com/kubecore/docs)** - Complete platform guide

## 🆘 Support

For questions, issues, or contributions:

- **Issues**: Create GitHub issues for bugs and feature requests
- **Discussions**: Use GitHub Discussions for questions and ideas
- **Documentation**: Check the comprehensive guides in each directory
- **Community**: Join our community channels for real-time support

---

**Built with ❤️ using the Kubecore Platform**
