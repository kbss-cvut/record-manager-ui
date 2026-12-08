# Confidential OIDC client used by auth-proxy (oauth2-proxy) to authenticate users accessing db-server and s-pipes from outside
resource "keycloak_openid_client" "auth_proxy" {
  realm_id  = keycloak_realm.realm.id
  client_id = "auth-proxy"
  name      = "auth-proxy"
  enabled   = true

  access_type                  = "CONFIDENTIAL"
  client_secret                = var.auth_proxy_client_secret
  standard_flow_enabled        = true
  direct_access_grants_enabled = false

  valid_redirect_uris = [var.auth_proxy_redirect_url]

  # On Keycloak logout (e.g. from Record Manager) the browser also calls auth-proxy sign out, removing its session cookie
  frontchannel_logout_enabled = true
  frontchannel_logout_url     = var.auth_proxy_sign_out_url
}
