variable "account_id" {
  description = "Cloudflare account ID"
  type        = string
}

variable "script_name" {
  description = "Cloudflare Worker name"
  type        = string
}

variable "domain" {
  description = "Custom domain for the static website"
  type        = string
}

variable "zone_name" {
  description = "Cloudflare zone name"
  type        = string
}

variable "content_path" {
  description = "Path to a static website file or directory"
  type        = string
}

