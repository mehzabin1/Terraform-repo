resource "aws_vpc" "name" {

  cidr_block = "10.0.0.0/16"

  tags = {
    Name = "dev"
  }
}
resource "aws_subnet" "dev-pub-1" {
  cidr_block              = "10.0.0.0/24"
  vpc_id                  = aws_vpc.name.id
  availability_zone       = "us-east-1a"
  map_public_ip_on_launch = true

  tags = {
    Name = "dev-subnet-1"
  }
}
resource "aws_internet_gateway" "dev" {
  vpc_id = aws_vpc.name.id

  tags = {
    Name = "dev-igw"
  }
}
