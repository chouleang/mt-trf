#module "static_singlefile" {
#  source = "../../../providers/cloudflare/modules/static-site"

#  account_id   = var.cloudflare_account_id
#  script_name  = "muoy-static-singlefile"
#  domain       = "singlefile.dev.muoy1.space"
#  zone_name    = "muoy1.space"
#  content_path = "${path.root}/site/singlefile"
#}

module "static_actuary" {
  source = "../../../providers/cloudflare/modules/static-site"

  account_id   = var.cloudflare_account_id
  script_name  = var.script_name
  domain       = "actuary.dev.muoy1.space"
  zone_name    = "muoy1.space"
  content_path = "${path.root}/site/actuary"
}

