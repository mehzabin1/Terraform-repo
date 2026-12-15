terraform {
  backend "s3" {
    bucket = "remote-backend0"
    key    = "terraform.tfstate"
    region = "us-east-1"
  }
}
