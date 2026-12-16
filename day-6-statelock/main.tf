resource "aws_vpc" "name" {

  cidr_block = "10.0.0.0/16"

  tags = {
    Name = "dev"
  }
}
resource "aws_internet_gateway" "dev" {
  vpc_id = aws_vpc.name.id

  tags = {
    Name = "dev-igw"
  }
}