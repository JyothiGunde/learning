resource "aws_instance" "myec2" {
	ami = "ami-07ff62358b87c7116"
	instance_type = "t2.nano"

	tags = {
		Name = "demo-ec2"
	}
}