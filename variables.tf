variable "domain_name" {
  description = "Primary domain name for the certificate"
  type        = string
  validation {
    condition     = length(var.domain_name) > 0
    error_message = "domain_name must not be empty."
  }
}

variable "subject_alternative_names" {
  description = "List of additional domain names (SANs) for the certificate"
  type        = list(string)
  default     = []
}

variable "validation_method" {
  description = "Validation method (DNS or EMAIL)"
  type        = string
  default     = "DNS"
  validation {
    condition     = contains(["DNS", "EMAIL"], var.validation_method)
    error_message = "validation_method must be DNS or EMAIL."
  }
}

variable "key_algorithm" {
  description = "Algorithm for the certificate key pair"
  type        = string
  default     = "RSA_2048"
}
