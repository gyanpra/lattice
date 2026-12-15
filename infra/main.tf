resource "aws_lb_listener" "payments_https" {
  load_balancer_arn = aws_lb.payments.arn
  port              = 443
  protocol          = "HTTPS"
  ssl_policy        = "ELBSecurityPolicy-TLS13-1-0-PQ-2025-09"
  certificate_arn   = aws_acm_certificate.api.arn

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.payments.arn
  }
}

resource "aws_kms_key" "invoice_signing" {
  description              = "Signs invoices sent to customers"
  customer_master_key_spec = "RSA_2048"
  key_usage                = "SIGN_VERIFY"
  deletion_window_in_days  = 30
}

resource "aws_kms_key" "statements" {
  description             = "Encrypts monthly statements at rest"
  deletion_window_in_days = 30
}

# Post-quantum replacement for aws_kms_key.invoice_signing, added by Veystrix Lattice.
# Point signers at this key, then retire the old one once nothing verifies with it.
resource "aws_kms_key" "invoice_signing_mldsa" {
  description              = "Signs invoices sent to customers (ML-DSA-65, post-quantum)"
  customer_master_key_spec = "ML_DSA_65"
  key_usage                = "SIGN_VERIFY"
  deletion_window_in_days  = 30
}
