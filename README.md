
# AWS ECS V2 — URL Shortener & Analytics Platform

<img width="1440" height="900" alt="image" src="https://github.com/user-attachments/assets/1e8fbe7b-2bc8-4f61-b7a1-b05dbc76d44d" />


![AWS](https://img.shields.io/badge/AWS-Cloud-FF9900?logo=amazonwebservices&logoColor=white) ![Terraform](https://img.shields.io/badge/Terraform-IaC-844FBA?logo=terraform) ![Docker](https://img.shields.io/badge/Docker-Containers-2496ED?logo=docker&logoColor=white) ![GitHub Actions](https://img.shields.io/badge/GitHub_Actions-CI%2FCD-2088FF?logo=githubactions&logoColor=white) ![Python](https://img.shields.io/badge/Python-FastAPI-3776AB?logo=python&logoColor=white) ![Go](https://img.shields.io/badge/Go-Microservices-00ADD8?logo=go&logoColor=white)

A production-style containerised URL shortening and analytics platform built on AWS ECS Fargate with infrastructure provisioned through Terraform and automated delivery through GitHub Actions.

This project explores how to engineer a secure, scalable and maintainable cloud application. It brings together microservices, asynchronous event processing, private networking, deployment strategies, automated security scanning and infrastructure lifecycle management.

## Table of contents

- [Application demonstration](#application-demonstration)
- [Project objectives](#project-objectives)
- [Architecture](#architecture)
- [Technology stack](#technology-stack)
- [Microservices](#microservices)
- [Networking and security](#networking-and-security)
- [Infrastructure as Code](#infrastructure-as-code)
- [CI/CD and DevSecOps](#cicd-and-devsecops)
- [Deployment strategy](#deployment-strategy)
- [Monitoring and observability](#monitoring-and-observability)
- [Engineering challenges and solutions](#engineering-challenges-and-solutions)
- [Getting started](#getting-started)
- [Testing and evidence](#testing-and-evidence)
- [Cost management](#cost-management)
- [Future improvements](#future-improvements)

## Application demonstration

https://github.com/user-attachments/assets/86385e05-7794-4bb6-ace0-d55fe9ed0a6f


## Project objectives

- Deploy three independently managed containerised services on ECS Fargate
- Decouple request handling from analytics processing using Amazon SQS
- Run application workloads in private subnets without public IP addresses or a NAT gateway
- Provision reproducible infrastructure using modular Terraform and remote state
- Authenticate GitHub Actions to AWS using OIDC rather than long-lived access keys
- Prevent images with detected critical vulnerabilities from being published to ECR
- Implement ECS blue/green deployments for externally facing services
- Establish logging, monitoring and controlled infrastructure destruction

## Architecture

**<img width="788" height="887" alt="image" src="https://github.com/user-attachments/assets/3800a15e-a635-484a-8771-4953d4d10298" />**

### Application request flow

1. A user accesses the application through Route 53 domain
2. HTTPS traffic reaches the Application Load Balancer with TLS provided by ACM and web traffic protection provided by AWS WAF
3. The ALB routes requests to the relevant API or dashboard target group
4. The API creates shortened URLs and retrieves the original destination when a short link is accessed
5. Click events are published to Amazon SQS for asynchronous processing
6. The Go worker consumes events, processes analytics and persists results in PostgreSQL
7. The dashboard service queries analytics data and exposes reporting endpoints

Redis provides a caching layer in the architecture. The worker does not require a public listener or direct user access.

### Logical service flow

```mermaid
flowchart TD
    U[User] --> DNS[Route 53]
    DNS --> ALB[Application Load Balancer / HTTPS]
    WAF[AWS WAF] -. protects .-> ALB
    ALB --> API[API - FastAPI]
    ALB --> DASH[Dashboard - Go]
    API --> DB[(RDS PostgreSQL)]
    API --> CACHE[(ElastiCache Redis)]
    API --> Q[Amazon SQS]
    Q --> WORKER[Worker - Go]
    Q -. failed messages .-> DLQ[Dead-letter queue]
    WORKER --> DB
    DASH --> DB
```

## Technology stack

| Technology | Purpose |
|---|---|
| Amazon ECS / Fargate | Container orchestration and serverless container compute |
| Amazon ECR | Container image registry |
| Application Load Balancer | HTTPS ingress, health checks and traffic routing |
| Amazon VPC | Public/private subnet isolation and networking |
| VPC endpoints | Private connectivity to supported AWS services |
| Amazon RDS PostgreSQL | Persistent application and analytics data |
| Amazon ElastiCache Redis | Caching layer |
| Amazon SQS | Asynchronous event processing and dead-letter queue |
| Route 53 / ACM | DNS and TLS certificates |
| AWS WAF | Web application protection |
| IAM / Secrets Manager | Access control and secret management |
| CloudWatch | Logs, metrics and alarms |
| Amazon S3 | Terraform remote state |
| Terraform | Infrastructure provisioning |
| Docker / Docker Compose | Container packaging and local development |
| GitHub Actions / OIDC | Automated delivery and temporary AWS credentials |
| Trivy / TFLint | Vulnerability scanning and Terraform linting |
| Python / FastAPI / Go | Application and microservice development |

## Microservices

All three services run in a single ECS cluster, with separate task definitions and services.

| Service | Language | Port | Responsibility |
|---|---|---|---|
| API | Python / FastAPI | 8080 | URL creation, redirects and click event publication |
| Worker | Go | 8090 (health server, where enabled) | SQS consumption and analytics processing |
| Dashboard | Go | 8081 | Analytics queries and reporting |

### API endpoints

| Method | Endpoint | Purpose |
|---|---|---|
| POST | `/shorten` | Create a shortened URL |
| GET | `/r/{id}` | Redirect to the original URL |
| GET | `/stats/{id}` | Retrieve URL statistics |
| GET | `/healthz` | Application health check |

### Dashboard endpoints

| Endpoint | Purpose |
|---|---|
| `/summary` | Aggregate analytics |
| `/url/{id}` | Analytics for an individual URL |
| `/recent` | Recent activity |
| `/top` | Popular URLs |
| `/healthz` | Service health check |

These are service-level routes. Public paths depend on the ALB listener configuration.

### Asynchronous processing and reliability

SQS decouples the redirect request from analytics processing, so the API does not need to wait for the worker to finish processing an event. The worker uses long polling, persists analytics in PostgreSQL and deletes messages only after successful processing. Processed-message tracking helps prevent duplicate processing when messages are delivered more than once. A dead-letter queue isolates repeatedly failing messages for investigation.

## Networking and security

### Public and private subnet design

The infrastructure is deployed in `eu-west-2`, using a VPC with CIDR `10.0.0.0/16`.

- Public subnets host the internet-facing ALB and route internet traffic through an internet gateway
- Private subnets host ECS tasks, RDS, Redis and interface endpoints
- ECS tasks do not require public IP addresses
- Security groups restrict communication between the ALB, application services, database, cache and endpoints

### NAT-free AWS connectivity

Instead of routing private workloads through a NAT gateway, the design uses VPC endpoints:

| Endpoint | Type | Purpose |
|---|---|---|
| ECR API | Interface | ECR API operations |
| ECR DKR | Interface | Container registry access |
| S3 | Gateway | Downloading ECR image layers |
| CloudWatch Logs | Interface | Sending container logs |
| Secrets Manager | Interface | Retrieving application secrets |
| SQS | Interface | Publishing and consuming messages |

Private DNS and endpoint security groups enable access to the relevant AWS APIs. The ECS security group also needs HTTPS egress to the S3 managed prefix list for ECR image layer downloads.

### Security controls

- HTTPS ingress with ACM certificates and HTTP-to-HTTPS redirection
- AWS WAF associated with the ALB
- Private application and data workloads
- Separate ECS execution, application task and deployment IAM roles
- Secrets Manager for database credentials rather than embedding credentials in task definitions
- GitHub OIDC authentication with a repository- and branch-scoped trust policy
- Critical vulnerability scanning before publishing container images
- Remote Terraform state excluded from source control

The deployment role currently uses broad development permissions across the required AWS services.

## Infrastructure as Code

Terraform provisions and manages the AWS infrastructure through reusable child modules. Each module declares its Terraform and AWS provider requirements, while the root module configures the provider and remote backend.

```text
.
├── .github/
│   └── workflows/
│       ├── cicd.yaml
│       ├── terraform.yaml
│       └── destroy.yaml
├── app/
│   ├── Dockerfile
│   └── requirements.txt
├── services/
│   ├── worker/
│   └── dashboard/
├── terraform/
│   ├── main.tf
│   ├── provider.tf
│   ├── .terraform.lock.hcl
│   └── modules/
│       ├── alb/
│       ├── cloudwatch/
│       ├── dns/
│       ├── ecs/
│       ├── iam/
│       ├── networking/
│       ├── rds/
│       ├── redis/
│       ├── security/
│       ├── sqs/
│       ├── vpc-endpoints/
│       └── waf/
└── README.md
```

*Simplified repository layout.*

### Remote state and dependencies

Terraform state is stored in S3, allowing the local environment and GitHub Actions to operate against the same infrastructure state. The provider lock file is committed to preserve provider selection; state files, downloaded providers and sensitive variable files are excluded from Git.

The ECR repository, OIDC role/provider and state bucket are bootstrap resources managed separately from the application stack. Terraform looks up the existing ECR repository through a data source and constructs image references from its repository URL.

## CI/CD and DevSecOps

Three manually triggered GitHub Actions workflows separate image delivery, infrastructure deployment and destruction.

### 1. Container build and publication

`cicd.yaml`

```mermaid
flowchart LR
    A[Checkout] --> B[OIDC authentication]
    B --> C[ECR login]
    C --> D[Docker matrix build]
    D --> E[Trivy scan]
    E -->|Pass| F[Push to ECR]
    E -->|Critical finding| G[Fail workflow]
```

A matrix builds the API, worker and dashboard images independently using their respective build contexts. Trivy scans each image before publication and returns a non-zero exit code when critical vulnerabilities are detected.

### 2. Terraform deployment

`terraform.yaml`

```mermaid
flowchart LR
    A[Checkout and OIDC] --> B[Terraform setup]
    B --> C[Format check]
    C --> D[Init and validate]
    D --> E[TFLint]
    E --> F[Trivy config scan]
    F --> G[Terraform plan]
    G --> H[Apply saved plan]
```

The workflow validates infrastructure configuration before applying the saved plan. Terraform runs from the `terraform/` directory.

### 3. Infrastructure destruction

`destroy.yaml`

A separate manually triggered workflow requires a confirmation input before generating and applying a destroy plan. Bootstrap resources remain outside the application stack so that the workflow retains access to its state and credentials.

### Authentication

GitHub Actions requests an OIDC token and exchanges it for temporary AWS credentials through STS. The IAM role ARN is supplied through the `AWS_ROLE_ARN` GitHub secret. No static AWS access key is required by these workflows.

## Deployment strategy

The API and dashboard use ECS native blue/green deployment configurations, while the background worker uses rolling deployments.

Blue/green deployments maintain separate application revisions and target groups so that traffic can be moved to a replacement revision after deployment checks. The previous revision can provide a rollback path, subject to the configured deployment and rollback behaviour.

The worker has no public load balancer requirement and processes messages from SQS independently.

**[Insert blue/green deployment diagram and ECS deployment screenshots here]**

The current image publication approach uses service-specific tags (`api`, `worker`, `dashboard`). Publishing a new image under an existing tag does not automatically trigger a new ECS deployment; a new task definition revision or explicit redeployment is required.

## Monitoring and observability

CloudWatch provides centralised container logs and infrastructure metrics. ALB health checks and target group metrics support service health monitoring, and configured alarms help identify application or routing failures.

Useful signals include ECS running task counts, CPU and memory utilisation, ALB unhealthy targets and HTTP 5xx responses, SQS queue depth and message age, and database health.

**[Insert CloudWatch logs, alarms and ECS task health screenshots here]**

## Engineering challenges and solutions

### 1. ECS tasks could not pull images from ECR

**Problem:** Private ECS tasks failed with `CannotPullContainerError` despite ECR interface endpoints being configured.

**Root cause:** ECR stores image layers in S3. The restrictive ECS security group did not permit the necessary HTTPS traffic to the S3 managed prefix list.

**Solution:** Configured the S3 gateway endpoint for the private route tables and permitted HTTPS egress to the S3 prefix list, alongside ECR interface endpoint connectivity.

**Lesson:** Private service connectivity must account for the complete dependency chain, not just the primary AWS API.

### 2. Database connection failed when injecting a Secrets Manager secret

**Problem:** The API encountered a PostgreSQL invalid DSN error when a complete JSON secret was injected into `DATABASE_URL`.

**Root cause:** The application expected a PostgreSQL connection string, not a JSON object containing credentials.

**Solution approach:** Inject the username and password as individual secret values, supply the database host, port and name separately, and construct the connection safely in the application. Verify that each database-consuming service supports the chosen environment variable contract.

**Lesson:** Secure secret delivery must also match the application's expected configuration format.

### 3. GitHub OIDC authentication failed

**Problem:** GitHub Actions repeatedly received `Not authorized to perform sts:AssumeRoleWithWebIdentity`.

**Root cause:** The IAM trust policy expected the conventional repository subject, but the actual GitHub token subject included immutable owner and repository IDs.

**Solution:** Inspected the token's non-secret claims, compared the actual subject and audience with the IAM trust policy, and updated the subject condition to match the repository and main branch exactly.

**Lesson:** Diagnose federation using actual identity claims rather than repeatedly broadening trust policies.

### 4. Terraform could not access remote state or provision resources

**Problem:** Terraform encountered S3 `HeadObject` 403 errors, followed by missing Route 53, EC2 and IAM permissions.

**Root cause:** Successful OIDC authentication did not imply authorisation to access the state bucket or manage infrastructure.

**Solution:** Added state-specific S3 permissions and the AWS service permissions required for the deployment. Scoped IAM role management to project role names and constrained PassRole to ECS services.

**Lesson:** Authentication and authorisation are separate concerns. A deployment identity must have permissions for the complete resource lifecycle, including reads and destruction.

### 5. IAM policies were created before their roles

**Problem:** Terraform returned `404 NoSuchEntity` when creating inline API and worker policies.

**Root cause:** Policy resources referenced role-name variables rather than the IAM role resources, so Terraform could not infer the dependency.

**Solution:** Replaced the variable references with direct resource references, including the execution role's Secrets Manager policy.

```hcl
# Before
role = var.api_task_role_name

# After
role = aws_iam_role.api-task-role.name
```

**Lesson:** Resource references establish implicit dependencies and enable correct creation and destruction ordering without unnecessary explicit `depends_on` declarations.

### 6. Critical vulnerabilities blocked the container pipeline

**Problem:** Trivy detected critical findings in AnyIO and Debian packages, including OpenSSL and Perl. The pipeline stopped before publishing the affected image.

**Remediation approach:** Updated the Python base image from the end-of-life Python 3.9 release to a supported release, pinned the reported patched AnyIO version, upgraded runtime OS packages and added fresh base-image pulling and package-version verification to the troubleshooting approach.

**Lesson:** Container security involves both application dependencies and operating system packages. Rebuilding an image is not enough unless the patched versions are actually present in the scanned image.

### 7. Terraform provider binaries exceeded GitHub's file size limit

**Problem:** A downloaded AWS provider binary of approximately 800 MB was included in Git history, causing the push to fail.

**Root cause:** Terraform's generated `.terraform/` directory had been tracked in source control.

**Solution approach:** Exclude generated provider directories, state and plan files with `.gitignore`, remove the large binary from unpushed Git history and retain `.terraform.lock.hcl`.

**Lesson:** Infrastructure repositories should contain declarative configuration and dependency locks, not downloaded binaries or sensitive state.

### 8. Recursive TFLint checks reported warnings

**Problem:** TFLint reported missing Terraform and AWS provider version declarations across child modules and the root module.

**Root cause:** The root provider configuration selected the provider version, but recursive linting also expected individual modules to declare their requirements.

**Solution:** Declare version requirements in each module and retain the root provider constraint. Keep the lint rules enabled rather than suppressing the warnings.

**Lesson:** Explicit module requirements improve compatibility, maintainability and reuse.


## Getting started

### Prerequisites

- AWS account with appropriate deployment permissions.
- Terraform 1.13 or later, compatible AWS provider 6.x and Docker.
- GitHub repository with Actions enabled and an AWS OIDC role configured.
- Existing S3 state bucket and ECR repository.
- Registered domain and corresponding Route 53 hosted zone.
- Required Terraform input variables supplied securely.

### Local development

From the directory containing the Compose configuration:

```bash
docker compose up --build
docker compose logs -f
```

Local API and dashboard ports are 8080 and 8081 respectively, when mapped by Compose. Configure local environment variables and any required AWS service access before testing SQS-dependent functionality.

### Deploy through GitHub Actions

1. Configure bootstrap resources and the `AWS_ROLE_ARN` repository secret.
2. Supply the required Terraform variables and verify domain ownership.
3. Run **Docker CICD Workflow** and confirm all three images are published.
4. Run the Terraform deployment workflow.
5. Verify ECS task health, ALB target health and application behaviour.

### Terraform commands

```bash
cd terraform
terraform init
terraform fmt -check -recursive
terraform validate
tflint --init
tflint --recursive
terraform plan -out=tfplan
terraform apply tfplan
```

Review the plan before applying. AWS infrastructure can incur charges.

### Destroy infrastructure

Use the dedicated GitHub Actions destroy workflow and enter the required confirmation value (`destroy`). Review any deletion protection, final snapshot requirements and retained resources before proceeding. Never delete the state file as a substitute for destroying infrastructure.

## Cost management

Fargate removes the need to manage EC2 worker instances. The NAT-free design avoids NAT gateway charges but introduces interface endpoint costs. RDS, Redis, the ALB, WAF, Fargate tasks and logging can also incur charges while deployed. The destroy workflow supports tearing down the application stack when it is not required. No measured cost savings are claimed without billing evidence.


## Author and acknowledgements

**Osman Albakri — DevOps / Cloud Engineering**

[GitHub](https://github.com/OsmanA12) · [LinkedIn](https://www.linkedin.com/in/osman-albakri-a8a57a292/)
