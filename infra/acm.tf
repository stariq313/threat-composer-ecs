resource "aws_acm_certificate" "app" {
  domain_name       = "threatcomposer.saqibt.com"
  validation_method = "DNS"

  lifecycle {
    create_before_destroy = true
  }

  tags = {
    Project = "ecsv1"
  }
}

resource "aws_acm_certificate_validation" "app" {
  certificate_arn = aws_acm_certificate.app.arn
}