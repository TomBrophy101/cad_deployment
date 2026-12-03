terraform {
  required_providers {
    render = {
      source  = "render-oss/render"
      version = ">= 1.4.0"
    }
  }
}

# Reads RENDER_API_KEY automatically from your environment / GitHub Secrets
provider "render" {
  owner_id = var.render_owner_id
}

resource "render_web_service" "cad_backend" {
  name          = var.service_name
  plan          = "free"
  region        = var.region
  start_command = "uvicorn app.main:app --host 0.0.0.0 --port $PORT"

  runtime_source = {
    native_runtime = {
      auto_deploy   = true
      branch        = "master"
      build_command = "pip install -r requirements.txt"
      repo_url      = "https://github.com/TomBrophy101/cad_backend"
      runtime       = "python"
    }
  }

  env_vars = {
    DATABASE_URL = {
      value = var.database_url
    }
  }

  lifecycle {
    ignore_changes = [environment_id]
  }
}

output "public_url" {
  value       = render_web_service.cad_backend.url
  description = "The public URL of your Render web service"
}
