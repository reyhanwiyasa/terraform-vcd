# variables.tf

variable "vcd_user" {
  description = "vCloud Director Username"
  type        = string
}

variable "vcd_password" {
  description = "vCloud Director Password"
  type        = string
  sensitive   = true
}

variable "vcd_org" {
  description = "vCloud Director Organization"
  type        = string
}

variable "vcd_vdc" {
  description = "vCloud Director Virtual Data Center"
  type        = string
}

variable "vcd_url" {
  description = "vCloud Director API URL"
  type        = string
}

variable "vcd_allow_unverified_ssl" {
  description = "Allow unverified SSL connections"
  type        = bool
  default     = true
}
