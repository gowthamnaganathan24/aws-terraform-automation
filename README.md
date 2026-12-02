# AWS Infrastructure Automation Using Terraform and GitHub Actions

## Project Overview

This project demonstrates the provisioning and automation of AWS infrastructure using Terraform and GitHub Actions. It implements reusable infrastructure modules, secure AWS authentication, remote state management, automated planning, manual deployment authorization, and infrastructure validation.

## Technologies Used

- Amazon Web Services (AWS)
- Terraform
- GitHub Actions
- AWS CLI
- Git and GitHub
- Amazon Linux 2023
- Apache HTTP Server
- Visual Studio Code
- Windows PowerShell

## AWS Infrastructure

The project provisions 21 Terraform-managed resources, including:

- Virtual Private Cloud (VPC)
- Two public subnets across different Availability Zones
- Internet Gateway
- Public route table and subnet associations
- Security group and network access rules
- EC2 instance
- Elastic IP and association
- S3 bucket with encryption, versioning and public access protection
- IAM role, policy and instance profile

## Infrastructure Configuration

| Component | Configuration |
|---|---|
| AWS Region | ap-southeast-2 |
| VPC CIDR | 10.0.0.0/16 |
| Public Subnet 1 | 10.0.1.0/24 |
| Public Subnet 2 | 10.0.2.0/24 |
| EC2 Instance Type | t3.micro |
| Operating System | Amazon Linux 2023 |
| Web Server | Apache |
| HTTP Port | 80 |
| Remote Backend | Amazon S3 |
| State Locking | Native S3 lockfile |
| Authentication | GitHub OIDC |

## Project Structure

```text
aws-terraform-automation/
├── .github/
│   └── workflows/
│       ├── terraform.yml
│       └── terraform-apply.yml
├── bootstrap/
│   ├── github-trust-policy.json
│   └── github-permissions-policy.json
├── modules/
│   ├── networking/
│   ├── ec2/
│   ├── s3/
│   └── iam/
├── .gitattributes
├── .gitignore
├── .terraform.lock.hcl
├── backend.tf
├── main.tf
├── outputs.tf
├── providers.tf
├── variables.tf
└── README.md
```

## CI/CD Workflow

### Automatic Terraform Plan

The Plan workflow executes automatically when changes are pushed to the main branch.

1. Checkout repository
2. Authenticate with AWS using OIDC
3. Set up Terraform
4. Check Terraform formatting
5. Initialize Terraform
6. Validate Terraform configuration
7. Generate Terraform plan
8. Upload the plan as a GitHub Actions artifact

### Manual Terraform Apply

The Apply workflow requires manual authorization before execution.

1. Review the successful Terraform Plan
2. Enter the approved Plan workflow run ID
3. Confirm deployment authorization
4. Verify the approved commit
5. Authenticate with AWS
6. Download the saved Terraform plan
7. Perform deployment safety checks
8. Execute Terraform Apply
9. Execute Terraform Outputs
10. Validate AWS infrastructure

## Security Implementation

- Temporary AWS credentials through GitHub OIDC
- No hardcoded AWS access keys
- Restricted IAM permissions
- EC2 IAM role and instance profile
- S3 encryption at rest
- S3 bucket versioning
- S3 public access protection
- Protected Terraform remote state
- Terraform state locking
- HTTP-only inbound security group access
- IMDSv2 enforcement
- Manual deployment authorization
- Deployment safety checks
- Short-lived Terraform plan artifacts

## Local Terraform Execution

Configure the AWS CLI profile in PowerShell:

```powershell
$env:AWS_PROFILE = "guvi-project3"
```

Execute Terraform:

```powershell
terraform init
terraform fmt -recursive
terraform validate
terraform plan
terraform apply
```

Review the Terraform plan before approving infrastructure changes.

## Deployment Validation

The following validations were successfully performed:

- AWS infrastructure provisioning
- Terraform configuration validation
- Remote state management and locking
- GitHub OIDC authentication
- Automated Terraform Plan
- Terraform plan artifact upload
- Manually authorized Terraform Apply
- Automated VPC tag modification
- Idempotent Terraform execution
- EC2 instance profile association
- AWS resource validation
- Web application connectivity with HTTP 200 OK

## Application

Application URL during testing:

http://32.237.8.161

The EC2 instance may be stopped when not required to minimize AWS charges.

## Challenges and Resolutions

### GitHub OIDC Authentication

Resolved an IAM trust policy mismatch by configuring the correct GitHub OIDC subject.

### Windows and Linux Line Endings

Resolved unexpected EC2 user data changes by implementing consistent Git line endings and Terraform user data normalization.

### Deployment Safety

Implemented safety checks to prevent unexpected infrastructure modifications and support repeated no-change deployments.

## Current Limitations

- The GitHub Actions deployment role supports restricted infrastructure updates rather than full provisioning from scratch.
- Manual authorization uses workflow dispatch instead of native independent reviewer approval.

## Cost Management

The EC2 instance is stopped when not required. AWS storage and public IPv4 charges may continue until the associated resources are removed.

## Conclusion

This project demonstrates modular AWS infrastructure provisioning using Terraform, secure GitHub Actions integration, automated planning, controlled deployment, and infrastructure validation.

## Project Information

**Project:** GUVI Project 03

**Title:** Automating AWS Infrastructure Deployment Using Terraform and GitHub Actions

**Author:** Gowtham N

**Repository:** https://github.com/gowthamnaganathan24/aws-terraform-automation