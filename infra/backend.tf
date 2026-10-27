terraform {
  backend "s3" {
    bucket       = "saqib-ecsv1-tfstate"
    key          = "ecsv1/terraform.tfstate"
    region       = "eu-west-2"
    encrypt      = true
    use_lockfile = true
  }
}