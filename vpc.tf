# Create VPC
resource "aws_vpc" "prod_vpc" {
  cidr_block           = var.vpc_cidr_block
  instance_tenancy     = "default"
  enable_dns_support   = "true"
  enable_dns_hostnames = "true"
  tags                 = { Name = "prod_vpc" }
}

# create public subnets
resource "aws_subnet" "prod_vpc_public_subnet_0" {
  vpc_id                  = aws_vpc.prod_vpc.id
  cidr_block              = var.public_subnets[0]
  map_public_ip_on_launch = "true"
  availability_zone       = var.az_us_west_2[0]
  tags                    = { Name = var.public_subnets[0] }
}

resource "aws_subnet" "prod_vpc_public_subnet_16" {
  vpc_id                  = aws_vpc.prod_vpc.id
  cidr_block              = var.public_subnets[1]
  map_public_ip_on_launch = "true"
  availability_zone       = var.az_us_west_2[1]
  tags                    = { Name = var.public_subnets[1] }
}

resource "aws_subnet" "prod_vpc_public_subnet_32" {
  vpc_id                  = aws_vpc.prod_vpc.id
  cidr_block              = var.public_subnets[2]
  map_public_ip_on_launch = "true"
  availability_zone       = var.az_us_west_2[2]
  tags                    = { Name = var.public_subnets[2] }
}

resource "aws_subnet" "prod_vpc_public_subnet_48" {
  vpc_id                  = aws_vpc.prod_vpc.id
  cidr_block              = var.public_subnets[3]
  map_public_ip_on_launch = "true"
  availability_zone       = var.az_us_west_2[3]
  tags                    = { Name = var.public_subnets[3] }
}

# create private subnets
resource "aws_subnet" "prod_vpc_private_subnet_64" {
  vpc_id            = aws_vpc.prod_vpc.id
  cidr_block        = var.private_subnets[0]
  availability_zone = var.az_us_west_2[0]
  tags              = { Name = var.private_subnets[0] }
}

resource "aws_subnet" "prod_vpc_private_subnet_80" {
  vpc_id            = aws_vpc.prod_vpc.id
  cidr_block        = var.private_subnets[1]
  availability_zone = var.az_us_west_2[1]
  tags              = { Name = var.private_subnets[1] }
}

resource "aws_subnet" "prod_vpc_private_subnet_96" {
  vpc_id            = aws_vpc.prod_vpc.id
  cidr_block        = var.private_subnets[2]
  availability_zone = var.az_us_west_2[2]
  tags              = { Name = var.private_subnets[2] }
}

resource "aws_subnet" "prod_vpc_private_subnet_112" {
  vpc_id            = aws_vpc.prod_vpc.id
  cidr_block        = var.private_subnets[3]
  availability_zone = var.az_us_west_2[3]
  tags              = { Name = var.private_subnets[3] }
}

# create Internet Gateway
resource "aws_internet_gateway" "prod_vpc_igw" {
  vpc_id = aws_vpc.prod_vpc.id
  tags   = { Name = "prod_vpc_igw" }
}

# create a public route
resource "aws_route_table" "prod_vpc_public" {
  vpc_id = aws_vpc.prod_vpc.id
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.prod_vpc_igw.id
  }
  tags = { Name = "prod_vpc_public" }
}

# route associateions public
resource "aws_route_table_association" "prod_vpc_public_subnet_0" {
  subnet_id      = aws_subnet.prod_vpc_public_subnet_0.id
  route_table_id = aws_route_table.prod_vpc_public.id
}

resource "aws_route_table_association" "prod_vpc_public_subnet_16" {
  subnet_id      = aws_subnet.prod_vpc_public_subnet_16.id
  route_table_id = aws_route_table.prod_vpc_public.id
}

resource "aws_route_table_association" "prod_vpc_public_subnet_32" {
  subnet_id      = aws_subnet.prod_vpc_public_subnet_32.id
  route_table_id = aws_route_table.prod_vpc_public.id
}

resource "aws_route_table_association" "prod_vpc_public_subnet_48" {
  subnet_id      = aws_subnet.prod_vpc_public_subnet_48.id
  route_table_id = aws_route_table.prod_vpc_public.id
}

# create a private route
resource "aws_route_table" "prod_vpc_private" {
  vpc_id = aws_vpc.prod_vpc.id
  # route {
  #   cidr_block = "0.0.0.0/0"
  #   nat_gateway_id = aws_nat_gateway.natgw.id
  # }
  tags = { Name = "prod_vpc_private" }
}

# route associateions private
resource "aws_route_table_association" "prod_vpc_private_subnet_64" {
  subnet_id      = aws_subnet.prod_vpc_private_subnet_64.id
  route_table_id = aws_route_table.prod_vpc_private.id
}

resource "aws_route_table_association" "prod_vpc_private_subnet_80" {
  subnet_id      = aws_subnet.prod_vpc_private_subnet_80.id
  route_table_id = aws_route_table.prod_vpc_private.id
}

resource "aws_route_table_association" "prod_vpc_private_subnet_96" {
  subnet_id      = aws_subnet.prod_vpc_private_subnet_96.id
  route_table_id = aws_route_table.prod_vpc_private.id
}

resource "aws_route_table_association" "prod_vpc_private_subnet_112" {
  subnet_id      = aws_subnet.prod_vpc_private_subnet_112.id
  route_table_id = aws_route_table.prod_vpc_private.id
}
