# Unit Tests for tf-atom-acm-certificate-aws
#
# These tests use a mock AWS provider — no real AWS calls are made.
# Assertions target plan-KNOWN values only (label pass-throughs, the
# module `enabled` flag). Computed ACM values (arn/id) are unknown under
# a mock provider and are intentionally not asserted on.
#
# Run:         terraform test -test-directory=tests/unit
# Verbose:     terraform test -test-directory=tests/unit -verbose

mock_provider "aws" {}

variables {
  namespace = "eg"
  stage     = "test"
  name      = "thing"
}

# ---------------------------------------------------------------------------
# Test: module is enabled by default and reports enabled = true
# ---------------------------------------------------------------------------
run "creates_when_enabled" {
  command = plan

  assert {
    condition     = output.enabled == true
    error_message = "Expected module to be enabled by default (output.enabled should be true)."
  }
}

# ---------------------------------------------------------------------------
# Test: setting enabled = false disables the module
# ---------------------------------------------------------------------------
run "disabled_creates_nothing" {
  command = plan

  variables {
    enabled = false
  }

  assert {
    condition     = output.enabled == false
    error_message = "Expected module to be disabled (output.enabled should be false when enabled = false)."
  }
}
