region = "us-east-1"
ami = "ami-00be561c77abfcb70"
instance_type = "t2.micro"
## This is the development environment-specific variables file
## You can create similar files for other environments like dev.tfvars, prod.tfvars and load them with -var-file option when running Terraform commands

# example command : terraform apply -auto-approve -var-file=dev.tfvars