mock_provider "aws" {}

# Standard tf-label inputs shared by every run block below.
variables {
  namespace   = "eg"
  stage       = "test"
  name        = "thing"
  domain_name = "example.com"
}

run "creates_when_enabled" {
  command = plan

  assert {
    condition     = output.enabled == true
    error_message = "Module should report enabled = true when enabled is left at its default."
  }

  assert {
    condition     = module.this.id == "eg-test-thing"
    error_message = "tf-label id should be 'eg-test-thing' for namespace=eg, stage=test, name=thing."
  }

  assert {
    condition     = length(aws_acm_certificate.this) == 1
    error_message = "Exactly one aws_acm_certificate should be planned when enabled."
  }

  assert {
    condition     = aws_acm_certificate.this[0].validation_method == "DNS"
    error_message = "validation_method should default to DNS."
  }
}

run "disabled_creates_nothing" {
  command = plan

  variables {
    enabled = false
  }

  assert {
    condition     = output.enabled == false
    error_message = "Module should report enabled = false when enabled = false is passed."
  }

  assert {
    condition     = length(aws_acm_certificate.this) == 0
    error_message = "No aws_acm_certificate should be planned when disabled."
  }

  assert {
    condition     = output.id == null && output.arn == null
    error_message = "id and arn outputs should be null when the module is disabled."
  }
}
