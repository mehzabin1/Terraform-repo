resource "aws_instance" "name-3" {
    ami           = var.ami # Replace with a valid AMI ID for your region
    instance_type = var.instance_type
}

