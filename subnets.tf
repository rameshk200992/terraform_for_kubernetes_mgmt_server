resource "aws_subnet" "subnet_1" {
  vpc_id                  = aws_vpc.kubernetes_vpc.id
  cidr_block              = var.cidr_subnet_1
  availability_zone       = "ap-south-1a"
  map_public_ip_on_launch = "true"

  tags = {
    Name = "Subnet-1"
  }
}

resource "aws_subnet" "subnet_2" {
  vpc_id                  = aws_vpc.kubernetes_vpc.id
  cidr_block              = var.cidr_subnet_2
  availability_zone       = "ap-south-1b"
  map_public_ip_on_launch = "true"

  tags = {
    Name = "Subnet-2"
  }
}