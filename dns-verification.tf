# Google Site Verification
resource "cloudflare_record" "txt_google_verification" {
  content = "\"google-site-verification=MkFIrd2HAFVuFVZwH4fAWn9rrDQLoQ31CKzPHK2a1q4\""
  name    = "ieeetamu.org"
  proxied = false
  ttl     = 3600
  type    = "TXT"
  zone_id = var.cloudflare_zone_id
}

# Brevo Verification Code
resource "cloudflare_record" "txt_brevo_code" {
  content = "\"brevo-code:2dc0ae653fb0b83da1c2232ebdcfc6db\""
  name    = "ieeetamu.org"
  proxied = false
  ttl     = 3600
  type    = "TXT"
  zone_id = var.cloudflare_zone_id
}

# Squarespace Domain Verification
resource "cloudflare_record" "cname_squarespace" {
  content = "verify.squarespace.com"
  name    = "jgkp847n7ytzrdnh8aw4"
  proxied = false
  ttl     = 1
  type    = "CNAME"
  zone_id = var.cloudflare_zone_id
}
