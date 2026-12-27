variable "db_password" {
  description = "PostgreSQL password"
  type        = string
  sensitive   = true
}

variable "ads_user" {
    description = "ADS user account"
    type        = string
    sensitive   = false
}