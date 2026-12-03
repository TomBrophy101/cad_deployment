# FastAPI App Deployed with Terraform (Render)

Infrastructure-as-Code configuration for provisioning and managing the [`cad_backend`](https://github.com/TomBrophy101/cad_backend) FastAPI web service on Render's free tier using Terraform and GitHub Actions.

## Repository Structure

* **`main.tf`** — Configures the `render-oss/render` provider and provisions `render_web_service.cad_backend` (`plan = "free"`, Python runtime, auto-deploy enabled on `master`).
* **`variables.tf`** — Defines input variables (`render_owner_id`, `service_name`, `region`, and sensitive `database_url`).
* **`.github/workflows/deploy.yml`** — Runs `terraform init`, `plan`, and `apply` on pushes to `master`.
* **`.github/workflows/destroy.yml`** — Manual workflow (`workflow_dispatch`) that imports a Render service by ID and destroys it via `terraform destroy`.

## GitHub Actions Secrets

Configure these secrets under **Settings > Secrets and variables > Actions**:

| Secret | Description |
| :--- | :--- |
| `RENDER_API_KEY` | Render account API key (`rnd_...`) |
| `RENDER_OWNER_ID` | Render workspace or user ID (`tea-...` or `usr-...`) |
| `RENDER_SERVICE_ID` | Existing Render service ID (`srv-...`) so CI adopts the live service |
| `DATABASE_URL` | PostgreSQL connection string (optional; defaults to `sqlite:///./test.db`) |

## Local Usage

```bash
export RENDER_API_KEY="rnd_your_api_key"
export TF_VAR_render_owner_id="tea_or_usr_your_id"

terraform init
terraform import render_web_service.cad_backend srv-xxxxxxxxxxxxxxxxxxxx
terraform plan
terraform apply
```