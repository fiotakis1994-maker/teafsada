---
name: Principle request
about: Suggest a new principle in organisation level
title: '🧭 New Principle Proposal'
labels: 'principle'
assignees: ''
type: user-story
project: 8

---
# 🧭 New Principle Proposal

**Issue Type**: Principle Definition  
**Family**: `Security | System Design | User Experience | Automation & Delivery | AI/ML | Organization`  
**SDLC Phase**: `Planning` | `Design` | `Development` | `Testing` | `Deployment` | `Monitoring` | `Feedback`

## Principle Definition
| Field | Description | Format | Example |
|-------|-------------|--------|---------|
| **Name** | Short, action-oriented title. | `string` | `Fault-Tolerance-First` |
| **Problem Statement** | What gap/risk does this address? | `text` | "Cascading failures in distributed systems." |
| **Key Objectives** | Outcomes to achieve. | `list` | `Isolate failures`, `Enable automated recovery` |
| **Related KPIs** | Metrics to track compliance. | `list` | `Uptime > 99.9%`, `MTTR < 1hr` |
| **Severity** | How much on a scale do you believe this priciple should be enforced | `number` | `1-10` |
| **Automation Targets** | Where can this be enforced? | `CI | CD | Monitoring | LLM` | `CI gates`, `LLM log analysis` |


## SDLC Integration
- **Affected Phases**:  
  - [ ] Planning & Requirements  
  - [ ] Design & Prototyping  
  - [ ] Development  
  - [ ] Testing  
  - [ ] Deployment  
  - [ ] Monitoring  
  - [ ] Feedback & Improvement

### Validation Criteria
- [ ] Does this principle align with existing company goals?
- [ ] Are there measurable metrics to track compliance (e.g., uptime, error rates)?
- [ ] Does it conflict with any existing principles?

### Validation
- [ ] Aligns with [Company Goal X](link).  
- [ ] No conflicts with existing principles.  
- [ ] Reviewed by `@security | @architecture`.

### Additional Context
- **Related Principles**: Link existing principles this interacts with (e.g., "Loose Coupling").  
- **Documentation References**: Attach RFCs, diagrams, or compliance standards.  
- **Stakeholders**: Tag teams/roles affected (e.g., `@backend`, `@security`).

### LLM/Automation Hooks
| Field | Description |  
|-------|-------------|  
| **LLM Use Case** | How can LLMs assist? |  
| **Config Snippets** | Code/API examples for automation. |  
