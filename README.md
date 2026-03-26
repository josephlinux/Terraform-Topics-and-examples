# Terraform Topics Reference Library

This repository is a collection of Terraform examples and snippets, reorganized for better discoverability and security.

## Repository Structure

The examples are categorized into the following subdirectories:

### [aws/](./aws)
Examples specific to AWS services:
- EC2, S3, IAM, Lambda, VPC, and EKS setup.

### [gcp/](./gcp)
- Google Cloud Platform VM setup example.

### [docker/](./docker)
- Terraform implementation for Docker resources.

### [core-features/](./core-features)
Basic and intermediate Terraform concepts:
- Data Sources, For-Loops, Backend/Remote State, Depends-on, Dynamic Blocks, Locals, Modules, Outputs, Provisioners, and more.

### [security/](./security)
- IAM Policy attachments/templates and Vault integration.

### [integrations/](./integrations)
- Examples using Ansible and Terragrunt.

## Best Practices Implemented
- **No Hardcoded Credentials**: All `shared_credentials_files` paths have been removed. Terraform will now use default credential chains.
- **Portability**: Key modules (like `aws/terraform-aws-ec2`) have been refactored to use `variables.tf` instead of hardcoded regions and AMIs.
- **Version Constraints**: Added `versions.tf` to key modules to ensure consistent provider and Terraform usage.
- **Logical Organization**: Folders are now grouped by technology and concept rather than a flat list.

## How to Use
Navigate to any subdirectory and run:
```bash
terraform init
terraform plan
```
Make sure your cloud credentials are set as environment variables or in your default `~/.aws/credentials` file.
