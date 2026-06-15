# Azure DevOps End-to-End Project

This repository contains a complete sample delivery chain for a Spring Boot application on Azure:

- Terraform provisions the Azure infrastructure.
- Spring Boot is built with Maven on Java 17.
- Docker packages the application.
- GitHub Actions builds, pushes, and deploys to AKS.
- Kubernetes runs the app behind a `LoadBalancer` service.

## Architecture

1. Terraform creates:
   - Resource Group
   - Virtual Network and Subnet
   - Azure Container Registry
   - Azure Kubernetes Service
   - Azure Key Vault
2. GitHub Actions builds the Spring Boot jar.
3. GitHub Actions builds and pushes the container image to ACR.
4. GitHub Actions connects to AKS and applies Kubernetes manifests.
5. The application is exposed through a Kubernetes `LoadBalancer` service.

## Folder Structure

- `.github/workflows/` - GitHub Actions pipeline.
- `terraform/` - Azure infrastructure as code.
- `src/` - Spring Boot source code and tests.
- `Dockerfile` - Container image definition.
- `k8s/` - Kubernetes deployment and service manifests.

## GitHub Secrets

Create these repository secrets before running the pipeline:

- `AZURE_CLIENT_ID`
- `AZURE_TENANT_ID`
- `AZURE_SUBSCRIPTION_ID`
- `AZURE_RESOURCE_GROUP`
- `AKS_CLUSTER_NAME`
- `AKS_NAMESPACE`
- `ACR_NAME`
- `ACR_LOGIN_SERVER`
- `IMAGE_NAME`

If you use a different naming convention, update the workflow variables accordingly.

## Terraform Workflow

1. Update `terraform/terraform.tfvars.example` with your values.
2. Run `terraform init` inside `terraform/`.
3. Run `terraform plan`.
4. Run `terraform apply`.

The Terraform stack uses managed identity for AKS and assigns `AcrPull` so the cluster can pull images from ACR.

## GitHub Actions Pipeline Stages

### Stage 1 - Build

- Checks out the repository.
- Installs Java 17.
- Builds the Spring Boot application with Maven.
- Uploads the packaged jar as an artifact.

### Stage 2 - Docker Build and Push

- Checks out the repository again.
- Restores the jar artifact.
- Logs in to Azure with GitHub OIDC.
- Logs in to ACR.
- Builds and pushes the Docker image from the packaged jar produced in Stage 1.

### Stage 3 - AKS Deployment

- Installs `kubectl`.
- Fetches AKS credentials.
- Creates the target namespace if it does not already exist.
- Applies the Kubernetes manifests.
- Updates the deployment image to the freshly pushed tag.

### Stage 4 - LoadBalancer Service

- The service manifest already declares `type: LoadBalancer`.
- Azure provisions a public load balancer for external access.

### Stage 5 - Secrets Usage

- The pipeline reads Azure and deployment settings from GitHub Secrets.
- No Azure credentials are hardcoded in the repository.

## Local Development

Build the app locally:

```bash
mvn clean package
```

Run the app locally:

```bash
mvn spring-boot:run
```

Build the container locally:

```bash
mvn clean package
docker build -t azure-devops-demo:local .
```

## Notes

- The Spring Boot app exposes `/` and `/api/health` for a simple smoke test.
- The container runs as a non-root user.
- The Dockerfile consumes the packaged jar, which keeps image builds fast and deterministic.
- Readiness and liveness probes hit Spring Boot Actuator health endpoints.
