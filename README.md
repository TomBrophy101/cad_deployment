# Clone Catcher — Cloud Deployment & Infrastructure-as-Code (`cad_deployment`)

Declarative Terraform (`render-oss/render`) configurations and GitHub Actions workflows for provisioning and managing the [**`cad_backend`**](https://github.com/TomBrophy101/cad_backend) FastAPI detection service on Render's free tier, alongside the broader **Clone Catcher** cloud stack.

## Live Stack Overview

- **Front-End Console (`cad_frontend`)** — Vue 3 + Vite Static Site (`https://cad-frontend-1rw7.onrender.com`)
- **Back-End Detection API (`cad_backend`)** — Python FastAPI Web Service (`https://cad-backend-tb.onrender.com/docs`)
- **Relational Datastore (`cad_db`)** — Render Managed PostgreSQL (isolated via private internal networking and Inbound IP Rules)
- **Deployment & IaC (`cad_deployment`)** — Declarative Terraform templates and CI/CD automation manifests

> **Deployment Note:** Live services auto-deploy directly from `master` via Render's native GitHub integration, while this repository maintains declarative Terraform definitions for reproducible provisioning and infrastructure portability.

## Repository Structure

- **`main.tf`** — Configures the `render-oss/render` provider and provisions `render_web_service.cad_backend` (`plan = "free"`, Python runtime, auto-deploy enabled on `master`).
- **`variables.tf`** — Defines input variables (`render_owner_id`, `service_name`, `region`, and sensitive `database_url`).
- **`.github/workflows/deploy.yml`** — Runs `terraform init`, `plan`, and `apply` on pushes to `master`.
- **`.github/workflows/destroy.yml`** — Manual workflow (`workflow_dispatch`) that imports a Render service by ID and destroys it via `terraform destroy`.

## GitHub Actions Secrets

Configure these secrets under **Settings > Secrets and variables > Actions**:

| Secret | Description |
| :--- | :--- |
| `RENDER_API_KEY` | Render account API key (`rnd_...`) |
| `RENDER_OWNER_ID` | Render workspace or user ID (`tea-...` or `usr-...`) |
| `RENDER_SERVICE_ID` | Existing Render service ID (`srv-...`) so CI adopts the live service |
| `DATABASE_URL` | Render Managed PostgreSQL internal connection string (optional; defaults to `sqlite:///./test.db` for local testing) |

## Local Usage

```bash
export RENDER_API_KEY="rnd_your_api_key"
export TF_VAR_render_owner_id="tea_or_usr_your_id"

terraform init
terraform import render_web_service.cad_backend srv-xxxxxxxxxxxxxxxxxxxx
terraform plan
terraform apply
```