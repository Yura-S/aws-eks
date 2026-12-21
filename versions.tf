terraform {
  backend "s3" {
    bucket       = "dev-eks-terraform-state-21-12-26"
    key          = "dev-eks/terraform.tfstate"
    region       = "us-east-1"
    encrypt      = true
  }
}