# ai-barq: Multi-Tenant LLM Usage and Billing Platform

This repository contains the complete code for a multi-tenant platform designed to track, manage, and bill for Large Language Model (LLM) usage. It includes a backend API, a frontend dashboard, an LLM gateway with retry and metrics, CI/CD pipelines, and Kubernetes deployment manifests (Helm).

## Project Structure

The project is organized into the following main components:

| Directory | Description |
| :--- | :--- |
| `backend/` | Python (FastAPI) API for core business logic, usage tracking, and data access. |
| `frontend/` | React/Next.js application for the Admin Billing Dashboard and Tenant Usage Panel. |
| `llm-gateway/` | Python service that acts as a proxy for LLM calls, handling retries, metrics, and usage recording. |
| `scripts/` | Shell scripts for deployment tasks like running database migrations and tenant provisioning. |
| `infra/` | Infrastructure-as-Code, including Helm charts for Kubernetes deployment and observability configurations. |
| `docs/` | Documentation, including onboarding guides, data mapping, and communication templates. |
| `.github/workflows/` | GitHub Actions CI/CD pipelines for testing and production deployment. |
| `postman/` | Postman collection for API smoke testing and manual verification. |

## Key Features

### 1. Multi-Tenant Usage Tracking
The `backend` is designed to ingest and aggregate LLM usage data per tenant, storing details like tokens used and estimated cost.

### 2. LLM Gateway
The `llm-gateway` is a critical component that provides resilience and observability:
- **Retry Logic:** Implements `call_with_retry` to handle transient LLM API failures.
- **Metrics:** Uses `record_usage` to log token consumption for billing and monitoring.

### 3. Billing Dashboards
- **Admin Billing Dashboard:** (`frontend/pages/admin/billing.tsx`) provides a comprehensive view of usage and cost across all tenants.
- **Tenant Usage Panel:** (`frontend/pages/tenant/usage.tsx`) allows individual tenants to monitor their own consumption and cap status.

### 4. Production Deployment
The `infra/helm/ai-barq-prod` chart provides a robust, production-ready deployment configuration for Kubernetes, including:
- **Canary Deployment:** The `deploy-prod.yml` workflow implements a canary release strategy with smoke tests before promotion.
- **Scalability:** Includes Horizontal Pod Autoscaler (`hpa.yaml`) and Pod Disruption Budget (`pdb.yaml`).
- **Observability:** Integration points for Grafana dashboard and runbooks for incident management.

## Getting Started

1.  **Clone the repository:**
    ```bash
    git clone <repo-url>
    cd ai-barq
    ```
2.  **Run Migrations:**
    ```bash
    ./scripts/deploy/run_migrations.sh
    ```
3.  **Provision a Tenant:**
    ```bash
    ./scripts/deploy/provision_tenant.sh --tenant acme
    ```
4.  **Deploy to Kubernetes:**
    ```bash
    helm upgrade --install ai-barq-prod infra/helm/ai-barq-prod --namespace ai-barq
    ```

This project is a complete, deployable solution for multi-tenant LLM usage and billing.
