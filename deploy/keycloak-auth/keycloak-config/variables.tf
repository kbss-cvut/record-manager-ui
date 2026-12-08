variable "kc_admin_user" {
  description = "Keycloak username"
  type        = string
}

variable "kc_admin_password" {
  description = "Keycloak password"
  type        = string
  sensitive   = true
}

variable "kc_url" {
  description = "Keycloak server URL"
  type        = string
  default     = "http://localhost:8080"
}

variable "kc_realm" {
  description = "Keycloak realm name"
  type        = string
}

variable "kc_access_token_lifespan" {
  description = "Access token lifespan"
  type        = string
  default     = "5m"
}
variable "auth_proxy_client_secret" {
  description = "Client secret of the auth-proxy Keycloak client used by auth-proxy"
  type        = string
  sensitive   = true
}

variable "auth_proxy_redirect_url" {
  description = "Public OAuth2 callback URL of auth-proxy"
  type        = string
}

variable "auth_proxy_sign_out_url" {
  description = "Public sign out URL of auth-proxy, called by Keycloak front-channel logout"
  type        = string
}
