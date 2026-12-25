# AWS Web Platform

**Project Status:** In Active Development

## Project Overview

This project focuses on designing and provisioning a secure, scalable, and maintainable AWS web platform using Terraform and Infrastructure as Code (IaC).

The project demonstrates practical cloud engineering and DevOps principles, including automated infrastructure provisioning, modular network architecture, remote state management, network segmentation, resource organization, and cloud security.

The infrastructure is being developed through linear steps, beginning with a secure networking and infrastructure management foundation before introducing application hosting, load balancing, continuous integration and deployment, and monitoring capabilities.

## Project Objectives

- Automate AWS infrastructure provisioning using Terraform.
- Establish a multi-Availability Zone network architecture.
- Implement secure remote Terraform state management.
- Separate public and private network resources.
- Design reusable and maintainable infrastructure configurations.
- Balance infrastructure availability, security, and operational costs.
- Establish a foundation for future CI/CD integration.

## Technology Stack

| Technology | Purpose |
|---|---|
| Amazon Web Services | Cloud infrastructure |
| Terraform | Infrastructure as Code |
| Amazon S3 | Remote Terraform state storage |
| Amazon VPC | Virtual network infrastructure |
| NAT Gateway | Private subnet outbound connectivity |
| AWS IAM | Authentication and resource access |
| Git and GitHub | Version control |
| HCL | Declarative infrastructure configuration |

## Infrastructure Architecture

The development environment is configured within the AWS US East (N. Virginia) region and spans two Availability Zones.

| Network Component | Configuration |
|---|---|
| VPC CIDR | 10.0.0.0/16 |
| Public Subnet 1 | 10.0.1.0/24 |
| Public Subnet 2 | 10.0.2.0/24 |
| Private Subnet 1 | 10.0.11.0/24 |
| Private Subnet 2 | 10.0.12.0/24 |
| Availability Zones | 2 |
| NAT Gateways | 1 |

### Network Design

- Public subnets provide a foundation for internet-facing resources.
- Private subnets provide an isolated network tier for future application workloads.
- A NAT Gateway enables outbound internet connectivity for private subnet resources.
- Availability Zones are selected dynamically using Terraform data sources.
- The Terraform AWS VPC module promotes infrastructure standardization and reusability.

## Remote State Management

A dedicated bootstrap configuration defines an Amazon S3 bucket for centralized Terraform state management.

The state management configuration incorporates:

- S3 bucket versioning for state recovery.
- AES-256 server-side encryption.
- S3 Block Public Access.
- Native S3 state locking to prevent concurrent state modifications.
- Dynamic bucket naming using the authenticated AWS account identity.
- Environment-specific state file organization.

Separating backend infrastructure from the development environment establishes a more maintainable infrastructure lifecycle.

## Security Considerations

Security is incorporated into the infrastructure design through:

- Public and private network segmentation.
- Encryption of Terraform state at rest.
- Prevention of public access to the Terraform state bucket.
- Native state locking.
- Exclusion of Terraform state files and sensitive variable files from version control.

Additional security controls will be introduced as the application infrastructure expands.

## Engineering Decisions

### Modular Infrastructure

The Terraform AWS VPC module reduces repetitive configuration and establishes a consistent approach to network provisioning.

### Multi-Availability Zone Design

Distributing subnets across two Availability Zones establishes a foundation for resilient application deployment.

### Cost Optimization

A single NAT Gateway is configured for the development environment to reduce operational expenses. This introduces an availability trade-off that will be reassessed for production environments.

### Resource Governance

Provider-level resource tagging identifies resources by project, environment, and management method, supporting infrastructure organization and future cost allocation.

### Environment Separation

The repository separates infrastructure bootstrapping from environment-specific configurations, creating a foundation for future staging and production environments.

## Repository Structure

```
AWS-Web-Platform/
├── bootstrap/
│   ├── main.tf
│   └── .terraform.lock.hcl
├── envs/
│   └── dev/
│       ├── backend.tf
│       ├── main.tf
│       ├── variables.tf
│       └── .terraform.lock.hcl
├── .gitattributes
├── .gitignore
└── README.md
```

## Development Roadmap

### Phase 1: Infrastructure Foundation

- [x] Terraform provider configuration
- [x] S3 remote state configuration
- [x] State encryption and versioning
- [x] Native S3 state locking configuration
- [x] Development environment configuration
- [x] Resource tagging

### Phase 2: Network Infrastructure

- [x] Custom VPC configuration
- [x] Multi-Availability Zone subnet architecture
- [x] Public and private subnet segmentation
- [x] NAT Gateway configuration
- [x] Terraform VPC module integration

### Phase 3: Application Infrastructure

- [ ] Security groups
- [ ] Application hosting
- [ ] Application Load Balancer
- [ ] Auto Scaling
- [ ] IAM roles and policies

### Phase 4: DevOps and Automation

- [ ] GitHub Actions CI/CD pipeline
- [ ] Automated Terraform validation
- [ ] Infrastructure security scanning
- [ ] Automated deployments

### Phase 5: Monitoring and Observability

- [ ] Amazon CloudWatch
- [ ] Centralized logging
- [ ] Infrastructure monitoring and alerting
- [ ] Cost monitoring

## Author

**Chika Elee**

Cloud Engineering | DevOps | Cloud Security

CompTIA Security+ Certified
