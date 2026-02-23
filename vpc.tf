resource "aws_vpc" "main" {
	cidr_block = "10.0.0.0/16"

	tags = {
		Name = "demo-vpc"
	}
}

resource "aws_subnet" "public" {
	vpc_id = aws_vpc.main.id
	cidr_block = "10.0.1.0/24"
	map_punlic_ip_on_launch = true

	tags = {
		Name = "Public"
	}
}

resource "aws_internet_gateway" "igw" {
	vpc_id = aws_vpc.main.id

	tags = {
		Name = "demo-IGW"
	}
}

resource "aws_route_table" "public_rt" {
	vpc_id = aws_vpc.main.id
	
	route {
		cidr_block = "0.0.0.0/0"
		gateway_id = aws_internet_gateway.igw.id
	}

	tags = {	
		Name = "Public-RT"
	}	
}

resource "aws_route_table_association" "public-rt" {
	subnet_id = aws_subnet.public.id
	route_table_id = aws_route_table.public_rt.id
}
	