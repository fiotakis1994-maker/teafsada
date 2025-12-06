---
name: KubEnv Request
about: Request a new environment for your project
title: 'KubEnv: [Project Name] - [Environment Type]'
labels: 'kubenv'
type: 'Feature'
assignees: 'AbstractVersion, dfourakis, meter-peter'
---

# 🌍 KubEnv Request

## 📋 Project Information

**Project Name:** <!-- Name of your project -->

**Requestor:** <!-- Your name and contact info -->

**Due Date:** <!-- When do you need this environment? -->

**Priority:** 
- [ ] 🔥 High (Urgent, blocking project progress)
- [ ] 🚀 Medium (Important but not blocking immediately)
- [ ] 🐢 Low (Future planning)

## ☁️ Basic Configuration

### Where should we deploy?
- [ ] ☁️ AWS
- [ ] 🪟 Azure
- [ ] 🌐 GCP
- [ ] 🚀 Scaleway

### What type of environment do you need?
- [ ] 🚀 Production (For live customer-facing services)
- [ ] 🧪 Development (For testing new features)
- [ ] 🔄 Hybrid (Combined development, preview & production)

### Public Access
- [ ] 🌐 This environment needs to be publicly accessible
  - Domain name (if known): <!-- e.g., myapp.example.com -->

## 📦 Applications to Deploy

List the applications that need to be deployed in this environment:
- [ ] <!-- Application name -->
- [ ] <!-- Application name -->
- [ ] <!-- Application name -->

## 🧰 Required Services

### Databases
- [ ] 🐘 PostgreSQL
- [ ] 🐬 MySQL 
- [ ] 🍃 ElasticSearch
- [ ] 🧠 Milvus (Vector database)
  - [ ] Standalone setup
  - [ ] Distributed setup
  - [ ] High availability setup

### Storage
- [ ] 📦 Object Storage (S3-compatible)
- [ ] 💾 File Storage
- [ ] 🗄️ Other: <!-- Specify if needed -->

### Observability
- [ ] 📊 Dashboards and metrics
- [ ] 📝 Log collection and search
- [ ] 🚨 Alerts (to Google Chat)
  - [ ] System issues
  - [ ] Service outages

## 🔑 Security Requirements

- [ ] 🔒 Standard security setup
- [ ] 🛡️ Enhanced security (specify): <!-- Add details if needed -->
- [ ] 🔐 Special compliance requirements: <!-- Add details if needed -->

## 📝 Additional Requirements

<!-- Any other information that would help us understand your needs -->

## 📋 Expected Usage

### How many users will access this environment?
- [ ] 👤 Small team (1-5 users)
- [ ] 👥 Medium team (6-20 users)
- [ ] 🧑‍🤝‍🧑 Large team (20+ users)

### Expected load/traffic?
- [ ] 🐣 Light (testing/internal use)
- [ ] 🚶 Moderate (limited external usage)
- [ ] 🏃 Heavy (significant production traffic)

## 💰 Budget Considerations

- [ ] 💵 Cost is a major constraint, must be under `900` euro p/m
- [ ] 💰 Standard budget allocation, must be between `1000-1500` euro p/m
- [ ] 💎 Performance is priority over cost, must be under `5000` eurp p/m

---

**Note for Platform Team:** This request will be evaluated and implemented according to our technical standards. We may reach out for additional information if needed.