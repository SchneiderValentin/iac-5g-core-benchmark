variable "proxmox_endpoint" {
  type        = string
  description = "Proxmox API URL"
}

variable "proxmox_api_token" {
  type        = string
  sensitive   = true
  description = "Format: <user>@pve!<token-id>=<token-secret>"
}

variable "proxmox_insecure" {
  type        = bool
  default     = false
  description = "Skip Proxmox TLS verification for self-signed lab certs"
}

variable "ssh_public_keys" {
  type        = list(string)
  description = "Authorized SSH keys to access provisioned VM"
}

variable "target_core" {
  type        = string
  description = "Provisioned core -> 'open5gs', 'aether', or 'none'. 'none' fo core-only teardown"

  validation {
    condition     = contains(["open5gs", "aether", "none"], var.target_core)
    error_message = "target_core must be \"open5gs\", \"aether\", or \"none\"."
  }
}
