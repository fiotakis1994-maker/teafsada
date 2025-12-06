---
name: User Story 🍄
about: This is a high level task that describes a functionality from user's prespective
title: '[USER STORY] 🍄'
labels: 'enhancement🍄'
type: 'Feature'
assignees: ''

---

## User Story Description

### **Description**
- As a **general user**, 
- I want to **be able to ....**,
- So that I **can ....**.

### **Priority:** 
- [ ] 🔥 High (Urgent, blocking project progress)
- [ ] 🚀 Medium (Important but not blocking immediately)
- [ ] 🐢 Low (Future planning)

### **Diagram**


```mermaid
---
config:
  layout: fixed
---
flowchart TD
    A("As a <b>User</b>") --> B("I want to <b>post a query to Noesis</b>")
    B --> C("So that I <b>get the answers to my question</b>") & G{"**Constraints**"}
    C --> F{"**Acceptance<br>Criteria**"}
    F --> H{"**Assumptions**"} & CR1("Noesis responds with a non-empty response")
    G --> CS1("No chatbot functionality") & CS2("Only text support")
    H --> AS1("Knowledge base consisted only from FEKs with year of publication > 1992")
    style G fill:#FFD700,stroke:#DAA520,stroke-width:2px
    style F fill:#FFD700,stroke:#DAA520,stroke-width:2px
```

### **Constraints:**
- Constrain 1
- Constrain 2
- Constrain 3

### **Assumptions:**
- Assumption 1
- Assumption 2
- Assumption 3


**Acceptance Criteria:**
- [ ] Acceptance 1
- [ ] Acceptance 2
- [ ] Acceptance 3


**List of items to be completed:**
- [ ] Item 1
- [ ] Item 2
- [ ] Item 3
  - [ ] SubItem 3.1 