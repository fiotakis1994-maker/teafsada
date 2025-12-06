# GitHub PR Automation: Resource Explanation and Use Case

## Resource Explanation and Purpose

### 1. Event Bus
**What it does**: Provides an internal messaging system for Argo Events.  
**Why it's needed**: Enables reliable communication between the webhook receiver (EventSource) and the workflow trigger (Sensor).

```yaml
# EventBus configuration
```

### 2. Event Source
**What it does**: Creates an HTTP endpoint that listens for GitHub webhook events.  
**Why it's needed**: Receives, validates, and processes webhook payloads from GitHub.

```yaml
# EventSource configuration
```

### 3. Ingress
**What it does**: Exposes the EventSource endpoint to the internet with TLS.  
**Why it's needed**: Allows GitHub to securely reach our webhook endpoint from outside the cluster.

```yaml
# Ingress definition
```

### 4. Service Account and RBAC
**What it does**: Provides the necessary permissions to create and manage workflows.  
**Why it's needed**: Kubernetes security requires specific permissions to create and interact with resources.

```yaml
# ServiceAccount, Role, and RoleBinding
```

### 5. Sensor
**What it does**: Watches for GitHub events and triggers appropriate workflows.  
**Why it's needed**: Connects event detection to workflow execution, with data transformation capabilities.

```yaml
# Sensor definition
```

## Use Case Scenario: Pull Request Workflow

### Scenario: Creating a Pull Request

When a developer creates a pull request in the designated GitHub repository, the following happens:

1. **Event Generation**: 
   - Developer creates a new PR titled "Update documentation"
   - GitHub webhook sends a `pull_request` event to our webhook URL

2. **Event Processing**:
   - EventSource receives the webhook payload
   - EventBus routes the event to the Sensor
   - Sensor extracts PR information (number, title, URL, author)

3. **Workflow Execution**:
   - Sensor triggers an Argo Workflow with the extracted PR data
   - Workflow runs in a container with the PR details as parameters
   - Workflow logs display the PR information

4. **Expected Output**:
   You would see a workflow pod with logs similar to:
   ```
   ===== Pull Request Information =====
   PR Number: 42
   PR Title: Update documentation
   PR URL: https://github.com/novelcore/demo-project/pull/42
   PR Author: your-username
   ======================================
   ```

### What makes this useful?

This automation framework can be extended to:
- Run automated tests on PR code
- Deploy preview environments
- Run code quality checks
- Update PR status based on test results
- Notify team members of new PRs
- Automate code reviews

### Verification Steps

1. **Before Pull Request**: 
   - Run `kubectl get workflows -n argo-events`
   - No workflows related to pull requests should be present

2. **Create a Pull Request**:
   - Create a new PR in your GitHub repository
   - Wait approximately 10-15 seconds

3. **After Pull Request**:
   - Run `kubectl get workflows -n argo-events`
   - You should see a new workflow named `pr-info-xxxxx`
   - Check logs with `kubectl logs -n argo-events -l workflows.argoproj.io/workflow=pr-info-xxxxx`
   - Logs should show the PR information you just created

This verification confirms the end-to-end flow is working - from GitHub webhook to EventSource to Sensor to Workflow execution.