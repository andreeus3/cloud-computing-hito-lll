terraform {
  backend "s3" {
    bucket       = "mibus-terraform-state-085903897868"
    key          = "dev/terraform.tfstate"
    region       = "eu-north-1"
    profile      = "mibus"
    encrypt      = true
    use_lockfile = true
  }
}