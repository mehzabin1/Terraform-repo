terraform {
  backend "s3" {
    bucket = "tfstate-bucket25"
    use_lockfile = true
    key    = "terraform.tfstate"
    region = "us-east-1"
  }
}
