# Azure Static Website Platform with Terraform

## Project Overview

This project demonstrates the deployment of a production-style static website platform on Microsoft Azure using Infrastructure as Code (IaC) principles with Terraform.

The platform hosts a static website using Azure Storage Static Website Hosting and delivers content globally through Azure Front Door. Monitoring, diagnostics, alerting, state management, and CI/CD automation are implemented to simulate a real-world cloud infrastructure deployment.

---

## Architecture
```text
                    GitHub Repository
                           │
                           ▼

                  GitHub Actions CI/CD

                           │
                           ▼

                    Terraform IaC

                           │
                           ▼

┌──────────────────────────────────────────┐
│          Azure Resource Group            │
│                                          │
│  Azure Storage Static Website            │
│              │                           │
│              ▼                           │
│       Azure Front Door                   │
│              │                           │
│              ▼                           │
│          End Users                       │
│                                          │
│  Log Analytics Workspace                 │
│              ▲                           │
│              │                           │
│  Diagnostic Settings                     │
│              │                           │
│              ▼                           │
│       Azure Monitor                      │
│       Metric Alerts                      │
└──────────────────────────────────────────┘
```

---

## Features

### Infrastructure as Code

- Terraform-managed Azure resources
- Remote Terraform state backend
- Modular Terraform architecture
- Reusable infrastructure components

### Web Hosting

- Azure Storage Static Website Hosting
- Custom index document
- Custom 404 page

### Global Content Delivery

- Azure Front Door Standard
- HTTPS-only traffic
- Global routing
- Front Door origin groups and origins

### Monitoring & Observability

- Azure Monitor
- Log Analytics Workspace
- Storage Account Diagnostics
- Front Door Diagnostics
- Availability Monitoring
- Latency Monitoring

### Alerting

- Azure Monitor Action Groups
- Storage Availability Alerts
- Front Door Latency Alerts

### CI/CD

- GitHub Actions Infrastructure Pipeline
- GitHub Actions Website Deployment Pipeline
- Automated content publishing
- Terraform validation and deployment

---

## Technologies Used

| Category | Technology |
|-----------|------------|
| Cloud Platform | Microsoft Azure |
| Infrastructure as Code | Terraform |
| CI/CD | GitHub Actions |
| CDN | Azure Front Door |
| Monitoring | Azure Monitor |
| Logging | Log Analytics Workspace |
| Storage | Azure Storage Account |
| Authentication | Azure Service Principal |
| Version Control | Git & GitHub |

---

## Repository Structure

```text
azure-static-website-platform/

│
├── terraform/
│   │
│   ├── backend.tf
│   ├── providers.tf
│   ├── main.tf
│   ├── variables.tf
│   ├── outputs.tf
│   │
│   └── modules/
│       │
│       ├── resource-group/
│       ├── storage-account/
│       ├── frontdoor/
│       └── monitoring/
│
├── website/
│   ├── index.html
│   ├── 404.html
│   ├── styles.css
│   └── assets/
│
├── .github/
│   └── workflows/
│       ├── terraform.yml
│       └── website-deploy.yml
│
└── README.md
```

---

## Deployed Azure Resources

### Resource Group

```text
Azure Resource Group
```

Provides the logical container for all project resources.

### Storage Account

```text
Azure Storage Account
```

Used for:

- Static Website Hosting
- Public Website Endpoint

### Azure Front Door

```text
Azure Front Door Standard
```

Provides:

- HTTPS
- Global Routing
- Edge Acceleration
- Single Public Endpoint

### Log Analytics Workspace

```text
Azure Log Analytics Workspace
```

Used to centralize:

- Application Logs
- Diagnostic Logs
- Monitoring Data

### Azure Monitor

Provides:

- Alert Rules
- Metrics
- Operational Visibility

---

## Terraform Backend Configuration

Terraform state is stored remotely in Azure Storage rather than locally.

Benefits include:

- Consistent team workflows
- Secure state management
- State locking support
- Persistent infrastructure tracking

---

## CI/CD Pipelines

### Terraform Deployment Workflow

File:

```text
.github/workflows/terraform.yml
```

Pipeline Responsibilities:

- Terraform Init
- Terraform Validate
- Terraform Plan
- Terraform Apply

Triggered by:

```text
Terraform code changes
```

---

### Website Deployment Workflow

File:

```text
.github/workflows/website-deploy.yml
```

Pipeline Responsibilities:

- Azure Login
- Upload Static Website Content
- Overwrite Existing Content

Triggered by:

```text
Changes within the website directory
```

---

## Monitoring Configuration

Diagnostic settings are configured for:

### Storage Account

Collected Metrics:

- Transactions
- Capacity Usage

### Azure Front Door

Collected Logs:

- Access Logs
- Health Probe Logs

All telemetry is forwarded to the Log Analytics Workspace.

---

## Alerting Configuration

### Storage Availability Alert

Purpose:

```text
Notify when storage availability drops below acceptable thresholds.
```

### Front Door Latency Alert

Purpose:

```text
Notify when request latency exceeds expected values.
```

---

## Challenges and Lessons Learned

Throughout development, several real-world cloud engineering challenges were encountered and resolved:

### Azure RBAC Permissions

GitHub Actions initially failed to upload website content due to insufficient Storage Account permissions.

Resolution:

```text
Assigned Storage Blob Data Contributor role
```

### Front Door Origin Configuration

Origin host headers and certificate validation settings were required for successful routing.

Resolution:

```text
Configured origin_host_header
Configured certificate_name_check_enabled
```

### Terraform Refactoring

Converting infrastructure into reusable Terraform modules caused Terraform to plan resource destruction.

Resolution:

```text
Migrated resource state using terraform state mv
```

This preserved deployed Azure resources while transitioning to a modular architecture.

---

## Skills Demonstrated

- Azure Administration
- Terraform
- Infrastructure as Code
- Modular Terraform Design
- Terraform State Management
- CI/CD Automation
- Azure Front Door
- Azure Storage
- Azure Monitoring
- Logging & Diagnostics
- GitHub Actions
- Cloud Operations
- Troubleshooting
- Azure RBAC

---

## Future Enhancements

Potential improvements:

- GitHub OIDC Authentication
- Custom Domain
- Azure DNS
- Web Application Firewall (WAF)
- Multi-Environment Deployment (Dev/Test/Prod)
- Terraform Workspaces
- Azure Key Vault Integration
- Front Door Caching Rules

---

## Author

Built as part of my cloud engineering portfolio to strengthen skills in:

- Terraform
- Azure
- Infrastructure Automation
- Monitoring and Observability
- Cloud Operations
- DevOps Practices
