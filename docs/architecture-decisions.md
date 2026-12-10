# Architecture Decisions

This project was intentionally designed to simulate an enterprise-style cloud deployment rather than a basic static website implementation. Several architectural decisions were made to prioritize scalability, maintainability, observability, and automation.

---

### Why Azure Storage Static Website Hosting?

**Decision:**
Use Azure Storage Static Website Hosting instead of deploying a virtual machine or web server.

**Reasoning:**

- Lower operational overhead
- Native Azure service
- No servers to maintain
- Highly durable storage
- Cost-effective hosting solution
- Ideal for static website content

<!--
**Tradeoff:**

Static websites cannot execute server-side code. This architecture is best suited for portfolio sites, documentation, landing pages, and other static content.
-->
---

### Why Azure Front Door?

**Decision:**
Place Azure Front Door in front of the Storage Account.

**Reasoning:**

- Global entry point for users
- HTTPS termination
- Improved performance through Microsoft's edge network
- Ability to support custom domains
- Foundation for future Web Application Firewall (WAF) integration
- Enterprise-grade architecture pattern

<!--
**Tradeoff:**

Adds additional configuration complexity and cost compared to using the Storage Account website endpoint directly.
-->
---

### Why Terraform?

**Decision:**
Manage infrastructure using Terraform instead of manually provisioning resources in the Azure Portal.

**Reasoning:**

- Infrastructure can be recreated consistently
- Infrastructure changes can be version controlled
- Reduces configuration drift
- Enables automated deployments
- Improves portability and repeatability

<!--
**Tradeoff:**

Requires additional upfront effort and learning compared to manual deployment.
-->
---

### Why Remote Terraform State?

**Decision:**
Store Terraform state in an Azure Storage Account rather than keeping it local.

**Reasoning:**

- Protects state from accidental loss
- Enables collaboration
- Aligns with enterprise Terraform practices
- Centralizes infrastructure state management
- Supports future team-based workflows

<!--
**Tradeoff:**

Requires an additional Storage Account and backend configuration.
-->
---

### Why Modular Terraform Design?

**Decision:**
Refactor the Terraform configuration into reusable modules.

Modules created:

- Resource Group
- Storage Account
- Front Door
- Monitoring

**Reasoning:**

- Improves code organization
- Promotes reusability
- Simplifies maintenance
- Mirrors large-scale Terraform projects
- Allows components to be reused across environments

<!--
**Tradeoff:**

Introduces additional complexity and requires state migration when converting existing resources into modules.
-->
---

### Why GitHub Actions?

**Decision:**
Use GitHub Actions for deployment automation.

**Reasoning:**

- Integrates directly with source control
- Provides CI/CD capabilities
- Eliminates manual deployment processes
- Enables repeatable infrastructure deployments
- Supports future enhancements such as pull request validation

<!--
**Tradeoff:**

Requires additional authentication and workflow configuration.
-->
---

### Why Separate Infrastructure and Website Deployments?

**Decision:**
Create separate GitHub Actions workflows for infrastructure deployment and website content deployment.

**Reasoning:**

Infrastructure changes and website updates occur at different rates and have different risks.

Separating them provides:

- Faster website updates
- Reduced infrastructure risk
- Cleaner deployment pipelines
- Easier troubleshooting
- Better alignment with DevOps practices

<!--
**Tradeoff:**

Introduces an additional workflow to maintain.
-->
---

### Why Azure Monitor and Log Analytics?

**Decision:**
Implement monitoring, diagnostics, and centralized logging.

**Reasoning:**

Deploying infrastructure is only part of operating a cloud environment. Engineers must also be able to monitor and troubleshoot services.

This project includes:

- Log collection
- Diagnostic settings
- Centralized monitoring
- Availability alerts
- Latency alerts

These components provide operational visibility into the environment.

<!--
**Tradeoff:**

Additional Azure resources increase complexity and cost but significantly improve observability.
-->
---

### Why Alerting?

**Decision:**
Configure Azure Monitor metric alerts.

**Reasoning:**

A healthy cloud environment should proactively notify administrators of issues.

Implemented alerts include:

- Storage Account availability monitoring
- Front Door latency monitoring

---
