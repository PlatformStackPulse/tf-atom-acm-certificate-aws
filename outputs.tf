output "enabled" {
  description = "Whether the module is enabled"
  value       = local.enabled
}

output "certificate_arn" {
  description = "ARN of the ACM certificate"
  value       = try(aws_acm_certificate.this[0].arn, null)
}

output "domain_name" {
  description = "Domain name of the certificate"
  value       = try(aws_acm_certificate.this[0].domain_name, null)
}

output "domain_validation_options" {
  description = "Domain validation options for DNS validation"
  value       = try(aws_acm_certificate.this[0].domain_validation_options, null)
}
