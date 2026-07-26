# -----------------------------------------------------------------------------
# Complete example: tf-atom-acm-certificate-aws
# -----------------------------------------------------------------------------

provider "aws" {
  region = "us-east-1"
}

module "acm_certificate" {
  source = "../../"

  namespace   = "eg"
  environment = "use1"
  stage       = "app"
  name        = "web"

  domain_name               = "app.example.com"
  subject_alternative_names = ["www.app.example.com"]
  validation_method         = "DNS"

  tags = {
    Team = "platform"
  }
}

output "certificate_arn" {
  description = "ARN of the requested certificate."
  value       = module.acm_certificate.arn
}

output "domain_validation_options" {
  description = "DNS records needed to validate the certificate."
  value       = module.acm_certificate.domain_validation_options
}
