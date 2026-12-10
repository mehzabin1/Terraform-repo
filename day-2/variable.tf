variable "vpc_cidr" {
    default = "10.0.0.0/16"
    type = "string"
}
variable "vpc_name" {
    default = "mehz_vpc"
    type = "string"
}
variable "sg_name" {
    default = "mysg"
    type = "string"
}