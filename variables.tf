variable "render_owner_id" {
  description = "Your Render workspace/owner ID (starts with tea- or usr-)"
  type        = string
}

variable "service_name" {
  description = "Name of the Render web service"
  type        = string
  default     = "cad_backend"
}

variable "region" {
  description = "Render deployment region"
  type        = string
  default     = "oregon"
}

variable "database_url" {
  description = "Database connection string (defaults to local SQLite on Render)"
  type        = string
  sensitive   = true
  default     = "sqlite:///./test.db"
}
