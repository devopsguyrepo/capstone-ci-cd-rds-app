terraform {

  backend "s3" {
    bucket       = "capstone-terraform-state-815941290809-ca-central-1"
    key          = "capstone/terraform.tfstate"
    region       = "ca-central-1"
    encrypt      = true
    use_lockfile = true
  }
}
