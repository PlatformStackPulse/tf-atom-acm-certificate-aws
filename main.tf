# -----------------------------------------------------------------------------
# tf-atom-acm-certificate-aws
#
# Single-resource atom: one aws_acm_certificate, gated by the standard `enabled`
# flag from context.tf and tagged via tf-label.
# -----------------------------------------------------------------------------

resource "aws_acm_certificate" "this" {
  count = local.enabled ? 1 : 0

  domain_name               = var.domain_name
  subject_alternative_names = var.subject_alternative_names
  validation_method         = var.validation_method
  key_algorithm             = var.key_algorithm

  tags = local.tags

  lifecycle {
    create_before_destroy = true
  }
}
