# Brevo DKIM
resource "cloudflare_record" "cname_brevo1_dkim" {
  content = "b1.ieeetamu-org.dkim.brevo.com"
  name    = "brevo1._domainkey"
  proxied = false
  ttl     = 3600
  type    = "CNAME"
  zone_id = var.cloudflare_zone_id
}

resource "cloudflare_record" "cname_brevo2_dkim" {
  content = "b2.ieeetamu-org.dkim.brevo.com"
  name    = "brevo2._domainkey"
  proxied = false
  ttl     = 3600
  type    = "CNAME"
  zone_id = var.cloudflare_zone_id
}

# Mailchimp DKIM
resource "cloudflare_record" "cname_k2_dkim" {
  content = "dkim2.mcsv.net"
  name    = "k2._domainkey"
  proxied = false
  ttl     = 3600
  type    = "CNAME"
  zone_id = var.cloudflare_zone_id
}

resource "cloudflare_record" "cname_k3_dkim" {
  content = "dkim3.mcsv.net"
  name    = "k3._domainkey"
  proxied = false
  ttl     = 3600
  type    = "CNAME"
  zone_id = var.cloudflare_zone_id
}

# Cloudflare DKIM
resource "cloudflare_record" "txt_cf_dkim" {
  content = "\"v=DKIM1; h=sha256; k=rsa; p=MIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEAiweykoi+o48IOGuP7GR3X0MOExCUDY/BCRHoWBnh3rChl7WhdyCxW3jgq1daEjPPqoi7sJvdg5hEQVsgVRQP4DcnQDVjGMbASQtrY4WmB1VebF+RPJB2ECPsEDTpeiI5ZyUAwJaVX7r6bznU67g7LvFq35yIo4sdlmtZGV+i0H4cpYH9+3JJ78k\" \"m4KXwaf9xUJCWF6nxeD+qG6Fyruw1Qlbds2r85U9dkNDVAS3gioCvELryh1TxKGiVTkg4wqHTyHfWsp7KD3WQHYJn0RyfJJu6YEmL77zonn7p2SRMvTMP3ZEXibnC9gz3nnhR6wcYL8Q7zXypKTMD58bTixDSJwIDAQAB\""
  name    = "cf2024-1._domainkey"
  proxied = false
  ttl     = 1
  type    = "TXT"
  zone_id = var.cloudflare_zone_id
}

# Cluster DKIM
resource "cloudflare_record" "txt_cluster_dkim" {
  content = "\"v=DKIM1; k=rsa; h=sha256; p=MIGfMA0GCSqGSIb3DQEBAQUAA4GNADCBiQKBgQDfMF5gP5oq9VjwwGozdsBqCL1nrPqhqoMlINIlRgvU7O70mQSs6EiNeV2M3PHDFaTbvGCpEk/tngm/i82u54y3AsGfPjgezlwcynOYbdrLoYrPViFUzm3+hdLyAh1c9d2EZu6lHBi1wt+bdmYvd/uhEmsjTZ5CGfDxCA0bQbBRxwIDAQAB\""
  name    = "cluster._domainkey"
  proxied = false
  ttl     = 1
  type    = "TXT"
  zone_id = var.cloudflare_zone_id
}
