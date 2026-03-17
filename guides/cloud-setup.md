# ☁️ Cloud CLI Setup

```powershell
winget install Amazon.AWSCLI
winget install Microsoft.AzureCLI
winget install Google.CloudSDK
winget install Hashicorp.Terraform
```

## Authentication

```powershell
# AWS
aws configure

# Azure
az login

# Google Cloud
gcloud auth login
gcloud config set project YOUR_PROJECT

# Terraform
terraform init
```
