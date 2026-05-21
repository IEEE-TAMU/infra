# Cloudflare Email Routing (@)
resource "cloudflare_record" "mx_root_1" {
  content  = "route1.mx.cloudflare.net"
  name     = "ieeetamu.org"
  priority = 66
  proxied  = false
  ttl      = 1
  type     = "MX"
  zone_id  = var.cloudflare_zone_id
}

resource "cloudflare_record" "mx_root_2" {
  content  = "route2.mx.cloudflare.net"
  name     = "ieeetamu.org"
  priority = 6
  proxied  = false
  ttl      = 1
  type     = "MX"
  zone_id  = var.cloudflare_zone_id
}

resource "cloudflare_record" "mx_root_3" {
  content  = "route3.mx.cloudflare.net"
  name     = "ieeetamu.org"
  priority = 22
  proxied  = false
  ttl      = 1
  type     = "MX"
  zone_id  = var.cloudflare_zone_id
}

# Brevo SMTP Relay (brevomail)
resource "cloudflare_record" "mx_brevomail_1" {
  content  = "smtp-relay-offshore-us-west1-v2.brevo.com"
  name     = "brevomail"
  priority = 5
  proxied  = false
  ttl      = 1
  type     = "MX"
  zone_id  = var.cloudflare_zone_id
}

resource "cloudflare_record" "mx_brevomail_2" {
  content  = "smtp-relay.brevo.com"
  name     = "brevomail"
  priority = 10
  proxied  = false
  ttl      = 1
  type     = "MX"
  zone_id  = var.cloudflare_zone_id
}

# SPF
resource "cloudflare_record" "txt_spf" {
  content = "\"v=spf1 include:_spf.mx.cloudflare.net include:spf.brevo.com include:spf0.tamu.edu include:spf1.tamu.edu include:spf2.tamu.edu include:spf3.tamu.edu include:spf4.tamu.edu ~all\""
  name    = "ieeetamu.org"
  proxied = false
  ttl     = 1
  type    = "TXT"
  zone_id = var.cloudflare_zone_id
}

# DMARC
resource "cloudflare_record" "txt_dmarc" {
  content = "\"v=DMARC1;  p=quarantine; rua=mailto:4c3c9e5f04d8482095691df0bb8be448@dmarc-reports.cloudflare.net,mailto:2de570d57a6d4c84a1e5644561660833@dmarc-reports.cloudflare.net\""
  name    = "_dmarc"
  proxied = false
  ttl     = 1
  type    = "TXT"
  zone_id = var.cloudflare_zone_id
}

# BIMI
resource "cloudflare_record" "txt_bimi" {
  content = "\"v=BIMI1; l=https://traefik-helper.ieeetamu.org/favicon.svg\""
  name    = "default._bimi"
  proxied = false
  ttl     = 1
  type    = "TXT"
  zone_id = var.cloudflare_zone_id
}
