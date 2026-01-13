# vpc
resource "aws_vpc" "testvpc" {
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true
  tags = {
    Name = var.tag_name
  }
}
# 2 public subnets
resource "aws_subnet" "testsub1" {
  map_public_ip_on_launch = true
  cidr_block              = var.sub1_cidr
  vpc_id                  = aws_vpc.testvpc.id
  availability_zone       = var.az1
}
resource "aws_subnet" "testsub2" {
  cidr_block              = var.sub2_cidr
  map_public_ip_on_launch = true
  vpc_id                  = aws_vpc.testvpc.id
  availability_zone       = var.az2
}
# igw
resource "aws_internet_gateway" "testigw" {
  vpc_id = aws_vpc.testvpc.id
}
# public route table
resource "aws_route_table" "testrt" {
  vpc_id = aws_vpc.testvpc.id
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.testigw.id
  }
}
# route table, subnet association
resource "aws_route_table_association" "rtassociate1" {
  subnet_id      = aws_subnet.testsub1.id
  route_table_id = aws_route_table.testrt.id
}
resource "aws_route_table_association" "rtassociate2" {
  subnet_id      = aws_subnet.testsub2.id
  route_table_id = aws_route_table.testrt.id
}