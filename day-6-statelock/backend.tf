terraform {
  backend "s3" {
    bucket = "tfstate-bucket25"
    key    = "terraform.tfstate"
    region = "us-east-1"
  }
}
