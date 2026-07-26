# -----------------------------------------------------------------------------
# Module-Specific Variables
#
# Note: Standard labeling variables (enabled, namespace, tenant, environment,
# stage, name, delimiter, attributes, tags, label_order, etc.) are provided
# by context.tf via the tf-label module.
# -----------------------------------------------------------------------------

variable "domain_name" {
  description = "Fully qualified domain name (FQDN) to request the certificate for."
  type        = string

  validation {
    condition     = length(var.domain_name) > 0
    error_message = "domain_name must be a non-empty string."
  }
}

variable "subject_alternative_names" {
  description = "Set of additional FQDNs to include as subject alternative names (SANs)."
  type        = list(string)
  default     = []
}

variable "validation_method" {
  description = "Which method to use for validation: DNS or EMAIL."
  type        = string
  default     = "DNS"

  validation {
    condition     = contains(["DNS", "EMAIL"], var.validation_method)
    error_message = "validation_method must be one of: DNS, EMAIL."
  }
}

variable "key_algorithm" {
  description = "Algorithm of the public/private key pair (e.g. RSA_2048, EC_prime256v1). Null uses the AWS default."
  type        = string
  default     = null
}
