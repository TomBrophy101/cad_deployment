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

resource "render_postgres" "cad_db" {
  name          = "cad_db"
  plan          = "free"
  region        = var.region
  version       = "16"
  database_name = "cad_db"
  database_user = "cad_user"

  lifecycle {
    ignore_changes = all
  }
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
      value = render_postgres.cad_db.connection_info.internal_connection_string
    }
  }

  lifecycle {
    ignore_changes = all
  }
}

resource "render_static_site" "cad_frontend" {
  name          = "cad_frontend"
  auto_deploy   = true
  branch        = "main"
  build_command = "npm install && npm run build"
  publish_path  = "dist"
  repo_url      = "https://github.com/TomBrophy101/cad_frontend"

  env_vars = {
    VITE_API_URL = {
      value = render_postgres.cad_db.connection_info.internal_connection_string
    }
  }

  lifecycle {
    ignore_changes = all
  }
}

output "database_url" {
  value       = render_postgres.cad_db.id
  description = "The connection URL for your Render Postgres database"
}

output "backend_url" {
  value       = render_web_service.cad_backend.url
  description = "The public URL of your Render web service"
}

output "frontend_url" {
  value       = render_static_site.cad_frontend.url
  description = "The public URL of your Render static site"
}