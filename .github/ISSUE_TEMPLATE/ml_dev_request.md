---
name: ML Development Request
about: Request the initiation of a new Machine Learning development task
title: 'ML Task: [Task Name]'
labels: ''
assignees: 'livieris'
---

# 🤖 ML Development Request

## 📋 Basic Information

**Title:** <!-- A clear, concise name for this ML development effort -->

**Objective:** <!-- Task's objective -->

**Primary Contact:** <!-- GitHub handle or email -->

**User Story:** <!-- GitHub link -->

**Priority:** 
- [ ] 🔥 High (Critical or time-sensitive)
- [ ] 🚀 Medium (Important but manageable)
- [ ] 🐢 Low (Exploratory or non-urgent)

## 📊 Problem Description

<!-- 
What problem is this task trying to solve?
How is it currently handled (if at all)?
What would success look like?
 -->

### 💡Use-case scenarios

<!-- Present some use-case scenarios for understanding the task's objectives -->

## 🧠 ML Task Type

- [ ] 📜 Text Classification  
- [ ] 🗣️ Named Entity Recognition (NER)  
- [ ] 🔄 Text Generation  
- [ ] 🧪 Sentiment Analysis  
- [ ] 🧩 Embedding/Vectorization  
- [ ] 🔍 Information Retrieval  
- [ ] 🤝 Dialogue/Conversational Modeling  
- [ ] 🧮 Classification/Regression (Tabular/Image)  
- [ ] ⏱️ Time-series Forecasting  
- [ ] 🧠 LLM Training/Fine-tuning  
- [ ] 🕹️ ML Agent Development  
- [ ] ⚙️ Other: <!-- Specify if other -->

## 🛠️ Dataset Details

### 📁 Data Source(s)
<!-- Where will the data come from? Links, databases, etc. -->

### 📐 Data Format
- [ ] 🧾 Structured (CSV/JSON)
- [ ] 📄 Unstructured (Text files)
- [ ] 🧊 Pre-tokenized
- [ ] 📦 External API
- [ ] 🧠 Pre-trained embeddings
- [ ] 🔄 Other: <!-- Specify -->

### 🔒 Data Sensitivity
- [ ] 🔓 Public
- [ ] 🔐 Internal
- [ ] 🛡️ Confidential (PII, sensitive data)

## 🏗️ Infrastructure Requirements

### Compute Resources:

- [ ] 🤏 Tiny (0.25 CPU, 225Mi Memory)
- [ ] 🐥 Light (0.5 CPU, 512Mi Memory)
- [ ] 🐓 Standard (1 CPU, 1Gi Memory)
- [ ] 🦃 Medium (2 CPU, 2Gi Memory)
- [ ] 🦅 Heavy (4+ CPU, 4Gi+ Memory)
- [ ] Custom: <!-- Specify -->

### Persistent Storage:
- [ ] 💾 No persistent storage needed
- [ ] 📊 Small (< 10GB)
- [ ] 📈 Medium (10GB - 100GB)
- [ ] 📚 Large (> 100GB)
- [ ] 🧠 Special requirements: <!-- Specify -->

### 🌐 Development Environment

- [ ] 🧪 Development
- [ ] 🔍 Preview
- [ ] 🚀 Production
- [ ] 🔄 Hybrid

## 🧪 Experiment Setup

### 🔧 Model Architecture
- [ ] 🧠 Transformer (e.g., BERT, GPT)
- [ ] 📘 RNN/LSTM
- [ ] 🧮 Traditional ML (e.g., SVM, Logistic Regression)
- [ ] 🧩 Custom Architecture

### 🧰 Framework
- [ ] 🤗 HuggingFace Transformers
- [ ] 🔥 PyTorch
- [ ] 🧪 TensorFlow/Keras
- [ ] 🧮 Scikit-learn
- [ ] ⚙️ Other: <!-- Specify -->

### 🎯 Evaluation Metrics
- [ ] 🧮 Accuracy
- [ ] 📈 GM score
- [ ] 🎯 Precision / Recall
- [ ] 📊 BLEU / ROUGE / METEOR
- [ ] ⏱️ Latency / Speed
- [ ] 🧪 Custom: <!-- Specify -->

## ⚙️ Technical Details

### 🔄 Dependencies
<!-- List Python packages, models, or other services required -->

### 📦 Environment
- [ ] 🧪 Local Dev
- [ ] ☁️ Cloud Compute (e.g., AWS/GCP)
- [ ] 📦 Docker
- [ ] 🔁 Jupyter Notebooks
- [ ] 🧠 MLFlow / Weights & Biases

### 📡 API Integration (if applicable)
- [ ] REST Endpoint
- [ ] gRPC Service
- [ ] Batch Job
- [ ] Stream Processing
- [ ] Not Applicable

## 🔐 Compliance & Security

- [ ] 🛡️ PII handling required
- [ ] 📝 Data retention policy needs review
- [ ] 📜 Model auditability/logging
- [ ] 🔒 No sensitive concerns

## 🚢 Deployment Plan

- [ ] 🧪 Prototype only
- [ ] 🚀 API deployment
- [ ] 🎛️ Batch pipeline
- [ ] 📦 Model registry (e.g., MLFlow)
- [ ] 🔄 Scheduled retraining

## 🔄 CI/CD & Ops

### 🧪 Testing Strategy
- [ ] ✅ Unit Tests
- [ ] ⚔️ Integration Tests
- [ ] 📈 Performance Evaluation
- [ ] 🔐 Bias/Fairness Checks
- [ ] 🔍 Manual Review

### 🔄 Model Lifecycle
- [ ] 🧠 One-time training
- [ ] 🔁 Periodic retraining
- [ ] ♻️ Continuous Learning
- [ ] 🧪 A/B Testing

## ✅ Acceptance Criteria

<!-- Define success criteria, e.g.:
- Model achieves X% accuracy on validation
- Deployment endpoint is live and documented
- Data used is validated for duplicates/nulls
- CI pipeline runs lint/test/build on PR
-->

<br/>

--- 

<br/>

## ✅ Checklist

- 🎯 ML task is clearly defined with success metrics and scope
- 🧠 Model selection or architecture rationale documented
- 📊 Data sources validated and pre-processing strategy defined
- 🔁 Training pipeline is modular and reproducible
- 🧪 Evaluation metrics aligned with business/user goals
- 🛡️ Data privacy and ethical considerations addressed
- 📈 Model performance tracked over time (via logs/metrics)
- 📚 Documentation provided for dataset, model, and usage
- 🔍 CI/CD includes testing, linting, and model checks (e.g., bias, performance)
- 🧪 Experiments and results versioned (e.g., MLflow, W&B)
- ❌ Error analysis plan outlined and mitigation steps documented
