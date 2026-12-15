resource "aws_instance" "name" {
  ami = "ami-077b05da33b42e8ba"
  instance_type = "t3.micro"
    
  tags ={
    Name = "server-1"
  }
}