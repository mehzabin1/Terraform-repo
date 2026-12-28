module "test" {
  source = "github.com/CloudTechDevOps/terraform0900am/Day-9-module" #ec2 and s3 bucket module

  region        = "us-east-1"
  ami           = "ami-03bb220679d2049ac"
  instance_type = "t3.micro"
}