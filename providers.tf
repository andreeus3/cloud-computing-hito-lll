provider "aws" {
  region  = "eu-north-1"
  profile = "mibus"
  default_tags {
    tags = {
      Project     = "MiBus"
      Environment = "dev"
      ManagedBy   = "Terraform"
    }
  }
}