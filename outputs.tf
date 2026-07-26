output "enabled" {
  description = "Whether the module is enabled."
  value       = local.enabled
}

output "id" {
  description = "The ARN (id) of the certificate."
  value       = try(aws_acm_certificate.this[0].id, null)
}

output "arn" {
  description = "The ARN of the certificate."
  value       = try(aws_acm_certificate.this[0].arn, null)
}

output "domain_name" {
  description = "The domain name the certificate was requested for."
  value       = try(aws_acm_certificate.this[0].domain_name, null)
}

output "status" {
  description = "Status of the certificate."
  value       = try(aws_acm_certificate.this[0].status, null)
}

output "domain_validation_options" {
  description = "Set of domain validation objects used to complete certificate validation."
  value       = try(aws_acm_certificate.this[0].domain_validation_options, null)
}
