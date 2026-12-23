variable "region" {
  description = "The AWS region to deploy resources in"
  type        = string
  default     = ""
}   

variable "ami" {
  description = "The AMI ID to use for the instance"
  type        = string
  default     = ""
}

variable "instance_type" { 
  description = "The instance type to use for the instance"
  type        = string
  default     = ""
}   