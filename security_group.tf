resource "aws_security_group" "ssh" {
	vpc_id = "vpc-0667d8087f224dbf6"
	name = "ssh"
}

resource "aws_vpc_security_group_ingress_rule" "allow_ssh" {
	security_group_id = aws_security_group.ssh.id
	from_port = 22
	to_port = 22
	tcp_protocol = "tcp"
	cidr_block = "0.0.0.0/0"
}

resource "aws_vpc_security_group_egress_rule" "allow_all" {
	security_group_id = aws_security_group.ssh.id
	cidr_block = "0.0.0.0/0"
	ip_protocol = "-1"
}