module "worker" {
  source  = "terraform-cloudflare-modules/workers/cloudflare"
  version = "1.0.0"

  account_id = var.account_id
  name       = var.script_name

  create_worker     = true
  create_version    = true
  create_deployment = true

  script = {
    assets = {
      directory = var.content_path

      config = {
        not_found_handling = "404-page"
      }
    }
  }

  worker = {
    subdomain = {
      enabled          = true
      previews_enabled = false
    }
  }

  domains = {
    primary = {
      hostname  = var.domain
      zone_name = var.zone_name
    }
  }
}

