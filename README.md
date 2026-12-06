# Capstone CI/CD RDS Application

A collaborative Cloud / DevOps project demonstrating containerization, Infrastructure as Code, CI/CD automation, and deployment on AWS.

## Project Overview

This project is a Flask-based user-management application with a PostgreSQL database and a lightweight web dashboard.

The original team project demonstrated an end-to-end deployment approach using Docker, Terraform, and AWS services. The application was deployed on Amazon ECS Fargate and made accessible through an Application Load Balancer, with Amazon RDS providing persistent database storage and CloudWatch supporting logging and monitoring.

### Key Technologies

- **Application:** Python, Flask, PostgreSQL.
- **Containerization:** Docker.
- **Infrastructure as Code:** Terraform.
- **CI/CD:** GitHub Actions.
- **AWS:** Amazon ECR, ECS Fargate, RDS PostgreSQL, Application Load Balancer.
- **Monitoring and Logging:** Amazon CloudWatch.
- **Security:** Trivy container vulnerability scanning.

## Application Features

- **User management API:** Create users, retrieve all users, and retrieve individual users.
- **Health check:** Endpoint that verifies application and database connectivity.
- **Web dashboard:** Create users and view the existing user list.
- **Database:** PostgreSQL persistence with automated table initialization.
- **Automated testing:** Pytest-based tests for application endpoints.

### API Endpoints

| Method | Endpoint | Description |
|---|---|---|
| GET | `/` | Serves the web dashboard |
| GET | `/health` | Checks database connectivity |
| GET | `/users` | Retrieves all users |
| GET | `/users/<id>` | Retrieves a user by ID |
| POST | `/users` | Creates a new user |

## Individual Contributions

My primary contributions to the collaborative project focused on:

- **AWS deployment:** Working on application deployment and configuration of supporting AWS infrastructure.
- **Infrastructure as Code:** Developing and maintaining Terraform configurations for AWS resources.
- **Monitoring and logging:** Configuring and validating CloudWatch logging and monitoring.
- **Troubleshooting:** Investigating infrastructure, deployment, application configuration, and database connectivity issues.

The original team deployment used the AWS account managed by our team lead, Varun. This repository preserves the collaborative project and its original development history.

## Ongoing Portfolio Improvements

I am continuing to improve the repository as an individual portfolio project, focusing on security, maintainability, and a separate deployment in my own AWS account.

Current improvements include:

- Removing hardcoded credentials and improving secret management.
- Hardening the Docker image and build configuration.
- Improving GitHub Actions workflow reliability.
- Integrating automated container vulnerability scanning with Trivy.
- Preparing a separate AWS deployment using my own AWS account.

The active public GitHub Actions workflow currently focuses on continuous integration and security validation. It runs automated tests, builds the Docker image, and performs Trivy vulnerability scans.

Application-library HIGH and CRITICAL vulnerability findings fail the workflow. Operating-system HIGH and CRITICAL findings are reported but currently do not fail CI.

**AWS deployment and Terraform execution are not currently enabled in the active workflow.** They will be introduced separately as part of the personal AWS deployment.

## Architecture

The following diagram represents the **original team deployment architecture**, not the current portfolio workflow.

```mermaid
flowchart LR
    Users[Application Users]

    subgraph GitHub["GitHub - Team Repository"]
        Repo[Source Code]
        Actions[GitHub Actions]
    end

    subgraph AWS["AWS Cloud - Original Team Environment"]
        ECR[Amazon ECR]

        subgraph VPC["Default VPC"]
            ALB[Application Load Balancer]
            ECS[ECS Fargate Service]
            RDS[(RDS PostgreSQL)]
        end

        CW[CloudWatch Logs and Metrics]
    end

    Terraform[Terraform]

    Users --> ALB
    ALB --> ECS
    ECS --> RDS

    Repo --> Actions
    Actions -->|Build and push image| ECR
    Actions -->|Apply infrastructure| Terraform
    Terraform -->|Provision and update| AWS
    ECR -->|Image pulled by ECS| ECS

    ECS -->|Container logs| CW
    RDS -->|Database metrics| CW
```

The original deployment used Terraform to manage AWS infrastructure, ECR to store container images, ECS Fargate to run the application, RDS PostgreSQL for persistent data, and CloudWatch for monitoring and logging.

GitHub Actions handled the original deployment process, including infrastructure provisioning, container image publishing, and ECS task definition updates.

## Current CI Workflow

The active public GitHub Actions workflow focuses on continuous integration and security validation. It does not currently deploy to AWS.

```mermaid
flowchart TD
    A[Code Push or Pull Request] --> B[GitHub Actions]
    B --> C[Source Checkout]
    C --> D[Python Tests and Coverage]
    D --> E[Docker Image Build]
    E --> F[Trivy Library Scan]
    F --> G[Trivy OS Package Scan]
    G --> H[CI Results]
```

Current workflow activities:

1. **Source checkout:** Retrieves the repository code.
2. **Build and test:** Installs Python dependencies and runs automated tests with coverage reporting.
3. **Docker image build:** Builds the application container image.
4. **Application dependency scanning:** Uses Trivy to identify vulnerabilities in application libraries. HIGH and CRITICAL findings fail the workflow.
5. **Operating-system package scanning:** Uses Trivy to identify OS package vulnerabilities. Findings are reported but are currently non-blocking.

The original AWS deployment workflow is preserved in the repository's development history under `docs/workflows-archive/`. The current CI workflow remains separate while I prepare the infrastructure and secure AWS access for my personal deployment.