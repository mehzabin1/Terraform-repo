#root module for Terraform configuration to pass variables and resources to child modules
module "instance" {
    source        = "../../modules/compute"
    ami           = "ami-03bb220679d2049ac"
    instance_type = "t2.micro"
    subnet_id     = module.network.subnet_id
    
}

module "network" {
    source      = "../../modules/network"
    vpc_cidr    = "10.0.0.0/16"
    subnet_cidr = "10.0.1.0/24"
}

# module "RDS" {
#     source      = "./modules/RDS"
  
# }