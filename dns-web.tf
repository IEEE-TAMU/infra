# Cloudflare Tunnel (wildcard + root)
resource "cloudflare_record" "cname_tunnel_wildcard" {
  content = "e85712be-d932-4554-866b-5b72f4ba2ca2.cfargotunnel.com"
  name    = "*"
  proxied = true
  ttl     = 1
  type    = "CNAME"
  zone_id = var.cloudflare_zone_id
}

resource "cloudflare_record" "cname_tunnel_root" {
  content = "e85712be-d932-4554-866b-5b72f4ba2ca2.cfargotunnel.com"
  name    = "ieeetamu.org"
  proxied = true
  ttl     = 1
  type    = "CNAME"
  zone_id = var.cloudflare_zone_id
}
