## Deployment Instructions

### Prerequisites

Install / Setup the following tools:

- Terraform
- Azure CLI
- Git
- GitHub Account
- Azure Subscription

Verify installations:

```bash
terraform version
```

```bash
az version
```

```bash
git --version
```

---

## Clone Repository

```bash
git clone <this-repository-url>
```

```bash
cd azure-static-website-platform
```

---

## Authenticate to Azure

Login to Azure:

```bash
az login
```

Verify the selected subscription:

```bash
az account show
```

If required, select the correct subscription:

```bash
az account set --subscription "<subscription-id>"
```

---

## Configure Terraform Backend

Create a Storage Account and Blob Container for Terraform state.

```bash
az group create \
  --name rg-tfstate \
  --location eastus
```

```bash
az storage account create \
  --name <unique-storage-account-name> \
  --resource-group rg-tfstate \
  --location eastus \
  --sku Standard_LRS
```

```bash
az storage container create \
  --name tfstate \
  --account-name <unique-storage-account-name>
```

Update:

```text
terraform/backend.tf
```

with the appropriate values.

---

## Initialize Terraform

Navigate to the Terraform directory:

```bash
cd terraform
```

Initialize:

```bash
terraform init
```

Validate configuration:

```bash
terraform validate
```

Format files:

```bash
terraform fmt -recursive
```

---

## Review Deployment Plan

Generate execution plan:

```bash
terraform plan
```

Review resources to be created.

Expected resources include:

- Resource Group
- Storage Account
- Azure Front Door
- Log Analytics Workspace
- Azure Monitor Alerts
- Diagnostic Settings

---

## Deploy Infrastructure

Apply configuration:

```bash
terraform apply
```

Type:

```text
yes
```

when prompted.

Deployment typically completes within a few minutes.

---

## Verify Terraform Outputs

Display outputs:

```bash
terraform output
```

Example:

```text
website_url
frontdoor_url
```

---

## Upload Website Content Manually

If not using GitHub Actions:

```bash
az storage blob upload-batch \
  --destination '$web' \
  --source ../website \
  --account-name <storage-account-name> \
  --auth-mode login \
  --overwrite
```

---

## Verify Website Deployment

Access the Storage Website endpoint:

```text
https://<storage-account>.z13.web.core.windows.net
```

Verify:

- Homepage loads
- CSS is applied
- Custom 404 page works

Test 404 page:

```text
https://<storage-account>.z13.web.core.windows.net/nonexistent-page
```

---

## Verify Azure Front Door

Access:

```text
https://<frontdoor-endpoint>.azurefd.net
```

Verify:

- HTTPS functions correctly
- Website content loads
- Front Door routes requests successfully

---

## Configure GitHub Secrets

Navigate to:

```text
Repository Settings
→ Secrets and Variables
→ Actions
```

Create:

```text
ARM_CLIENT_ID
ARM_CLIENT_SECRET
ARM_SUBSCRIPTION_ID
ARM_TENANT_ID
AZURE_STORAGE_ACCOUNT
```

These secrets are used by:

```text
terraform.yml
website-deploy.yml
```

---

## Deploy Infrastructure Through GitHub Actions

Push Terraform changes:

```bash
git add .
git commit -m "Update infrastructure"
git push
```

The Terraform workflow automatically runs:

```text
Terraform Init
Terraform Validate
Terraform Plan
Terraform Apply
```

---

## Deploy Website Through GitHub Actions

Modify website files:

```text
website/
```

Example:

```text
index.html
styles.css
404.html
```

Commit changes:

```bash
git add .
git commit -m "Update website content"
git push
```

The Website Deployment workflow automatically:

```text
Authenticates to Azure
Uploads website files
Overwrites previous versions
Publishes updates
```

---

## Verify Monitoring

Navigate to:

```text
Azure Portal
→ Monitor
→ Alerts
```

Verify:

- Storage Availability Alert
- Front Door Latency Alert

Navigate to:

```text
Azure Portal
→ Log Analytics Workspace
→ Logs
```

Execute:

```kusto
search *
| take 50
```

to verify logs are being collected.

---

## Destroy Infrastructure

To remove all Azure resources:

```bash
terraform destroy
```

Type:

```text
yes
```

when prompted.

This removes all infrastructure managed by Terraform while preserving the GitHub repository and source code.
