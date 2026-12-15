
# IAM role for the Ansible master
resource "aws_iam_role" "ansible_master" {
  name = "terraform-ansible-master-role"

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

# Allow the master to discover EC2 instances
resource "aws_iam_role_policy" "ec2_discovery" {
  name = "ec2-discovery"
  role = aws_iam_role.ansible_master.id

  policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Effect   = "Allow"
        Action   = ["ec2:DescribeInstances"]
        Resource = "*"
      }
    ]
  })
}

# Instance profile connects the IAM role to EC2
resource "aws_iam_instance_profile" "ansible_master" {
  name = "terraform-ansible-master-profile"
  role = aws_iam_role.ansible_master.name
}
