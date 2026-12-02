
terraform {
  backend "s3" {
    bucket       = "guvi-project3-tfstate-916592808279"
    key          = "networking/terraform.tfstate"
    region       = "ap-southeast-2"
    encrypt      = true
    use_lockfile = true
  }
}
