terraform {
  backend "s3" {
    bucket = "my-terraform-project-bucket-20261217"
    use_lockfile = true
    key    = "terraform.tfstate"
    region = "us-east-1"
  }
}