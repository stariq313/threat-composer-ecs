resource "aws_acm_certificate" "app" {
  domain_name       = "threatcomposer.saqibt.uk"
  validation_method = "DNS"

  lifecycle {
    create_before_destroy = true
  }

  tags = {
    Project = "ecsv1"
  }
}