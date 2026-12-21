variable "cloudflare_account_id" {
  description = "Muoy Cloudflare account ID"
  type        = string
}

resource "cloudflare_workers_script" "muoy_static_site" {
  account_id  = var.cloudflare_account_id
  script_name = "muoy-static-poc"

  content_file   = "worker.js"
  content_sha256 = filesha256("worker.js")
  main_module    = "worker.js"

  compatibility_date = "2026-12-21"

  assets = {
    directory = "site"

    config = {
      not_found_handling = "404-page"
    }
  }
}

resource "cloudflare_workers_script_subdomain" "muoy_static_site" {
  account_id  = var.cloudflare_account_id
  script_name = cloudflare_workers_script.muoy_static_site.script_name

  enabled          = true
  previews_enabled = false

  depends_on = [
    cloudflare_workers_script.muoy_static_site
  ]
}
data "cloudflare_zones" "muoy_domain" {
  account = {
    id = var.cloudflare_account_id
  }

  name   = "muoy1.space"
  status = "active"
}
resource "cloudflare_workers_custom_domain" "muoy_static_site" {
  account_id = var.cloudflare_account_id

  hostname = "dev.muoy1.space"
  service  = cloudflare_workers_script.muoy_static_site.script_name

  zone_id   = data.cloudflare_zones.muoy_domain.result[0].id
  zone_name = "muoy1.space"
}
