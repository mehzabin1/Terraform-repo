module "dev" {
  source        = "../module"
  region        = "us-east-1"
  ami           = "ami-03bb220679d2049ac"
  instance_type = "t3.micro"
}