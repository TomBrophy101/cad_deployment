terraform {
  required_providers {
    render = {
      source  = "render-oss/render"
      version = "~> 1.3"
    }
  }
}

# Reads RENDER_API_KEY from your environment variables / GitHub Secrets
provider "render" {
  owner_id = var.render_owner_id
}

resource "render_web_service" "cad_backend" {
  name   = "cad_backend"
  plan   = "free"
  region = "oregon"

  runtime_source = {
    native_runtime = {
      auto_deploy   = true
      branch        = "master"
      build_command = "pip install -r requirements.txt"
      repo_url      = "https://github.com/TomBrophy101/cad_backend"
      runtime       = "python"
      start_command = "uvicorn app.main:app --host 0.0.0.0 --port $PORT"
    }
  }

  # Optional: include only if using an external free Postgres URL (e.g., Neon/Supabase)
  env_vars = {
    DATABASE_URL = {
      value = var.database_url
    }
  }
}

output "public_url" {
  value       = render_web_service.cad_backend.url
  description = "The public URL of your Render web service"
}