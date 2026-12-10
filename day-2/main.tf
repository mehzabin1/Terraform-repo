resource "aws_vpc" "name" {

  cidr_block = var.vpc_cidr

  tags = {
    Name = var.vpc_name
  }
}
resource "aws_security_group" "name" {
  name = "mysg"
  vpc_id = aws_vpc.name.id
  tags = {
    Name = var.sg_name
  }
  ingress{
    from_port = 22
    to_port = 22
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  egress{
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_subnet" "name"{
vpc_id = aws_vpc.name.id
cidr_block = "10.0.0.0/24"
availability_zone = "us-east-1a"
tags={
  Name = "subnet1"
}
}
resource "aws_internet_gateway" "name" {
  vpc_id = aws_vpc.name.id
  tags={
    Name = "myigw"
  }
  
}
resource "aws_route_table" "name" {

  vpc_id = aws_vpc.name.id
  tags={
    Name = "myroute"
  }
  route {
    gateway_id = aws_internet_gateway.name.id
    cidr_block ="0.0.0.0/0"
  }
  
}

resource "aws_route_table_association" "name" {

  subnet_id      = aws_subnet.name.id
  route_table_id = aws_route_table.name.id

}
resource "aws_instance" "name" {
  ami = "ami-0f9601fd6d013c5fe"
  instance_type = "t3.micro"
  subnet_id      = aws_subnet.name.id
  vpc_security_group_ids = [aws_security_group.name.id]
  
  tags ={
    Name = "server-1"
  }
associate_public_ip_address = true
}