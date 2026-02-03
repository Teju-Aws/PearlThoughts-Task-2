
provider "aws" {
  region = "us-east-1"
}

resource "aws_vpc" "tej_vpc" {
  cidr_block = "10.0.0.0/16"

  tags = {
    Name = "tej-vpc"
  }
}

resource "aws_subnet" "public" {
  vpc_id            = aws_vpc.tej_vpc.id
  cidr_block        = "10.0.1.0/24"
  availability_zone = "us-east-1a"

  tags = {
    Name = "tej-public-subnet"
  }
}

resource "aws_subnet" "private" {
  vpc_id            = aws_vpc.tej_vpc.id
  cidr_block        = "10.0.2.0/24"
  availability_zone = "us-east-1b"

  tags = {
    Name = "tej-private-subnet"
  }
}

resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.tej_vpc.id

  tags = {
    Name = "tej-igw"
  }
}

resource "aws_route_table" "public_rt" {
  vpc_id = aws_vpc.tej_vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id
  }

  tags = {
    Name = "tej-public-rt"
  }
}


resource "aws_route_table_association" "public_assoc" {
  subnet_id      = aws_subnet.public.id
  route_table_id = aws_route_table.public_rt.id
}

resource "aws_eip" "nat_eip" {
  domain = "vpc"  # correct way to assign EIP for NAT in a VPC
}


resource "aws_nat_gateway" "nat" {
  allocation_id = aws_eip.nat_eip.id
  subnet_id     = aws_subnet.public.id

  tags = {
    Name = "tej-nat-gateway"
  }
}
resource "aws_route_table" "private_rt" {
  vpc_id = aws_vpc.tej_vpc.id

  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.nat.id
  }

  tags = {
    Name = "tej-private-rt"
  }
}


resource "aws_route_table_association" "private_assoc" {
  subnet_id      = aws_subnet.private.id
  route_table_id = aws_route_table.private_rt.id
}

resource "aws_security_group" "tej_sg" {
  name        = "tej-sg"
  description = "Allow SSH and HTTP"
  vpc_id      = aws_vpc.tej_vpc.id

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
    Name = "tej-sg"
  }
}

resource "aws_instance" "tej_instance" {
  ami                    = "ami-0532be01f26a3de55" # Ubuntu 22.04 (make sure available in us-east-1)
  instance_type          = "t3.medium"
  subnet_id              = aws_subnet.public.id
  vpc_security_group_ids = [aws_security_group.tej_sg.id]

  tags = {
    Name = "tej-instance"
  }
}
