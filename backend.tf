terraform {
  backend "s3" {
    bucket       = "bhavey96-terraform-state-2026-unique"
    key          = "aws-terraform-ec2-project/terraform.tfstate"
    region       = "ap-south-1"
    encrypt      = true
    use_lockfile = true
  }
}
