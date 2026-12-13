
## Creation of VPC ##
resource "aws_vpc" "dev" {
  cidr_block           = "10.0.0.0/16"
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name = "dev-vpc"
  }
}

## Creation of Subnets ##

# Public subnet
resource "aws_subnet" "dev-pub-1" {
  cidr_block              = "10.0.0.0/24"
  vpc_id                  = aws_vpc.dev.id
  availability_zone       = "us-east-1a"
  map_public_ip_on_launch = true

  tags = {
    Name = "dev-subnet-1"
  }
}

# Private subnet
resource "aws_subnet" "dev-pvt-2" {
  cidr_block        = "10.0.1.0/24"
  vpc_id            = aws_vpc.dev.id
  availability_zone = "us-east-1b"

  tags = {
    Name = "dev-subnet-2"
  }
}

## Creation of IGW ##
resource "aws_internet_gateway" "dev" {
  vpc_id = aws_vpc.dev.id

  tags = {
    Name = "dev-igw"
  }
}

## Creation of Public Route Table ##
resource "aws_route_table" "dev" {
  vpc_id = aws_vpc.dev.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.dev.id
  }

  tags = {
    Name = "dev-public-rt"
  }
}

## Public Route Table Association ##
resource "aws_route_table_association" "dev" {
  route_table_id = aws_route_table.dev.id
  subnet_id      = aws_subnet.dev-pub-1.id
}

## Creation of Elastic IP ##
resource "aws_eip" "eip" {
  domain = "vpc"

  tags = {
    Name = "my-elastic-ip"
  }
}

## Creation of NAT Gateway ##
resource "aws_nat_gateway" "nat" {
  allocation_id = aws_eip.eip.id
  subnet_id     = aws_subnet.dev-pub-1.id

  tags = {
    Name = "my-nat-gateway"
  }

  depends_on = [aws_internet_gateway.dev]
}

## Creation of Private Route Table ##
resource "aws_route_table" "dev-pvt" {
  vpc_id = aws_vpc.dev.id

  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.nat.id
  }

  tags = {
    Name = "dev-private-rt"
  }
}

## Private Route Table Association ##
resource "aws_route_table_association" "dev-pvt" {
  route_table_id = aws_route_table.dev-pvt.id
  subnet_id      = aws_subnet.dev-pvt-2.id
}

## Creation of Security Group ##
resource "aws_security_group" "sg" {
  name        = "custom-sg"
  description = "Allow SSH and HTTP"
  vpc_id      = aws_vpc.dev.id

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "dev-sg"
  }
}

## Creation of EC2 Instance ##
resource "aws_instance" "dev" {
  ami                         = "ami-00be561c77abfcb70"
  instance_type               = "t3.micro"
  subnet_id                   = aws_subnet.dev-pub-1.id
  vpc_security_group_ids      = [aws_security_group.sg.id]
  associate_public_ip_address = true

  tags = {
    Name = "dev-server"
  }
}

