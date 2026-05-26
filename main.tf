resource "aws_acm_certificate" "this" {
  count = module.this.enabled ? 1 : 0

  domain_name               = var.domain_name
  subject_alternative_names = var.subject_alternative_names
  validation_method         = var.validation_method
  key_algorithm             = var.key_algorithm

  lifecycle {
    create_before_destroy = true
  }

  tags = local.tags
}
