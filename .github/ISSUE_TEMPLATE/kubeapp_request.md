---
name: KubeApp Request
about: Request the creation of a new KubeApp service
title: 'KubeApp: [Service Name]'
labels: 'kubeapp'
assignees: 'AbstractVersion,dfourakis'
---

# 🧩 KubeApp Request

## 📋 Basic Information

**KubeApp Name:** <!-- Provide a descriptive name for your KubeApp -->

**Owner Team:** <!-- Team responsible for the KubeApp -->

**Primary Contact:** <!-- GitHub handle or email -->

**Priority:** 
- [ ] 🔥 High (Critical business functionality)
- [ ] 🚀 Medium (Important but not blocking)
- [ ] 🐢 Low (Nice to have)

## 🎯 Service Description

<!-- 
Describe the purpose and functionality of this KubeApp. 
What specific resource or domain functionality will it handle?
What problem does it solve?
-->

## 🛠️ Technical Details

### 💻 Programming Language
- [ ] 🐹 Go
- [ ] 🐍 Python
- [ ] ⚙️ .NET
- [ ] 📦 Node.js
- [ ] ⚛️ React
- [ ] 🪄 Other: <!-- Specify if other -->

### 🔄 Dependencies
<!-- List any external dependencies, services, or KubeApps this service will interact with -->

### 🏗️ Infrastructure Requirements

#### Persistent Storage:
- [ ] 💾 No persistent storage needed
- [ ] 📊 Small (< 10GB)
- [ ] 📈 Medium (10GB - 100GB)
- [ ] 📚 Large (> 100GB)
- [ ] 🧠 Special requirements: <!-- Specify any special storage needs -->

#### Compute Resources:
- [ ] 🤏 Tiny (0.25 CPU, 225Mi Memory)
- [ ] 🐥 Light (0.5 CPU, 512Mi Memory)
- [ ] 🐓 Standard (1 CPU, 1Gi Memory)
- [ ] 🦃 Medium (2 CPU, 2Gi Memory)
- [ ] 🦅 Heavy (4+ CPU, 4Gi+ Memory)
- [ ] 🦚 Custom: <!-- Specify if custom requirements -->

### 📡 API Requirements
- [ ] 🔄 REST API
- [ ] 📊 GraphQL
- [ ] 📨 Message-based (Pub/Sub)
- [ ] 🔌 gRPC
- [ ] 🧩 Other: <!-- Specify if other -->

### 🌐 Development Environment
- [ ] 🧪 Development
- [ ] 🔍 Preview 
- [ ] 🚀 Production
- [ ] 🔄 Hybrid

## 🔐 Compliance & Security

- [ ] 🔒 Standard security requirements
- [ ] 🛡️ Enhanced security (specify): <!-- If enhanced security is needed, specify requirements -->
- [ ] 📜 Compliance requirements (specify): <!-- If specific compliance needed, specify requirements -->

## 🚢 Rollout Strategy

- [ ] 🚀 Standard deployment
- [ ] 🐤 Canary deployment
- [ ] 🔄 Blue/Green deployment
- [ ] 🌊 Progressive delivery
- [ ] 🎛️ Custom: <!-- Specify if custom strategy needed -->

## 🔄 CI/CD Configuration

### Branch Patterns
- [ ] ✅ Standard branch patterns:
  - Main branch (production): PR merges from dev/feature/breaking branches
  - Dev branch (development): PR merges from bugfix/feature/breaking branches
  - Feature branches (feature/**): For new features (SemVer 0.1.0)
  - Bug fix branches (bugfix/**): For bug fixes (SemVer 0.0.1)
  - Breaking branches (breaking/**): For breaking changes (SemVer 1.0.0)
- [ ] 🔀 Custom branch patterns (specify): <!-- If different from standard -->

### Specific CI Requirements
- [ ] 🧪 Standard testing
- [ ] 🔍 Advanced testing (specify): <!-- If advanced testing is needed -->
- [ ] 📊 Performance testing, <!-- This tests applications’ performance by simulating different loads. Then we can calculate the capacity of the application. -->
- [ ] ✅ Acceptance/Smoke Testing, <!-- This is done after API development is complete. Simply validate if the APIs are working and nothing breaks. -->
- [ ] ⚔️ Integration Testing, <!-- This test combines several API calls to perform end-to-end tests. The intra-service communications and data transmissions are tested. -->
- [ ] 🔐 Security scanning
- [ ] 🔄 Custom builds (specify): <!-- If custom build requirements needed -->

## 🧰 Integration with KubeTools

Select the KubeTools this KubeApp needs to integrate with:

- [ ] 💦 **DAPR** - For microservice sdk development.
- [ ] 🚢 **ArgoCD/Rollouts** - For GitOps-based continuous delivery and progressive delivery
- [ ] 📊 **Prometheus/Grafana/Loki** - For observability (metrics/visualization/logs)
- [ ] 🔍 **OpenTelemetry/Tempo** - For distributed tracing
- [ ] 🗃️ **Minio** - For S3-compatible object storage
- [ ] 🔒 **Cert Manager** - For TLS certificate management
- [ ] 🌐 **Traefik** - For ingress and API gateway
- [ ] 🔑 **Zitadel** - For identity management and OIDC
- [ ] 💾 **Percona Postgress** - For database connection
- [ ] 🌌 **Milvus** - For database connection
- [ ] 👀 **Elastic Search** - For database connection
- [ ] 🧠 **Open AI ChatGPT** - For LLM as a service with chatGPT,  <!-- Specify model-->
- [ ] 🧠 **Anthropic Claude** - For LLM as a service with Claude,  <!-- Specify model-->
- [ ] 🔄 **Custom KubeTool (specify)**: <!-- If custom KubeTool is needed -->

## 📝 Additional Context

<!-- Add any other context, background information, or references -->

## ✅ Checklist

- [ ] 🎯 KubeApp follows single responsibility principle
- [ ] 🧩 Service design follows infrastructure decoupling principles
- [ ] 📡 API-first design approach applied
- [ ] 👁️ Observability requirements addressed (metrics, logs, traces)
- [ ] ⚙️ Configuration externalization strategy defined
- [ ] ❌ Error handling standards applied
- [ ] 📚 Documentation requirements identified
