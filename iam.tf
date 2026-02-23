resource "aws_iam_role" "myrole" {
	name = "demo-role"

	assume_role_policy = jsonencode({
		Version = "2012-10-17"
		Statement = [
			{
				Effect = "Allow"
				Principal = {
					Service = "ec2.amazonaws.com"
				}
				Action = "sts:AssumeRole"
			}
		]
	})
}

resource "aws_iam_policy" "mypolicy" {
	name = "S3ReadOnlyAccess"

	policy = jsonencode({
		Version = "2012-10-17"
		Statement = [ 
			{
				Effect = "Allow"
				Action = [
					"s3:ListBucket",
					"s3:GetObject"
				]
				Resource = [
					"arn:aws:s3:::bucketname",
					"arn:aws:s3:::bucketname/*"
				]
			}
		]
	})
		
}

resource "aws_iam_role_policy_attachment" "attach_policy" {
	role = aws_iam_role.myrole.name
	poilcy_arn = aws_iam_policy.mypolicy.arn
}