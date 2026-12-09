resource "aws_iam_role" "ec2_ssm" {
  name        = "mibus-ec2-ssm-role"
  description = "IAM role for MiBus EC2 instances"
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = "sts:AssumeRole"
        Principal = {
          Service = "ec2.amazonaws.com"
        }

      },
    ]
  })

  tags = {
    Name = "mibus-ec2-ssm-role"
  }

}

resource "aws_iam_role_policy_attachment" "ec2_ssm" {
  role       = aws_iam_role.ec2_ssm.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}

resource "aws_iam_instance_profile" "ec2_ssm" {
  name = "mibus-ec2-ssm-profile"
  role = aws_iam_role.ec2_ssm.name
  tags = {
    Name = "mibus-ec2-ssm-profile"
  }
}

resource "aws_instance" "bus" {
  ami                         = data.aws_ssm_parameter.amazon_linux.value
  instance_type               = var.instance_type
  subnet_id                   = var.public_subnet_id
  vpc_security_group_ids      = [var.bus_security_group_id]
  associate_public_ip_address = var.associate_public_ip_address
  iam_instance_profile        = aws_iam_instance_profile.ec2_ssm.name
  user_data                   = file("${path.module}/scripts/bootstrap.sh")
  root_block_device {
    volume_size           = var.root_volume_size
    volume_type           = var.root_volume_type
    encrypted             = var.root_volume_encrypted
    delete_on_termination = true
  }
  metadata_options {
    http_endpoint = "enabled"
    http_tokens   = "required"
  }
  credit_specification {
    cpu_credits = "standard"
  }

  tags = {
    Name = var.bus_instance_name
  }
}

resource "aws_instance" "user" {
  ami                         = data.aws_ssm_parameter.amazon_linux.value
  instance_type               = var.instance_type
  subnet_id                   = var.public_subnet_id
  vpc_security_group_ids      = [var.user_security_group_id]
  associate_public_ip_address = var.associate_public_ip_address
  iam_instance_profile        = aws_iam_instance_profile.ec2_ssm.name
  user_data                   = file("${path.module}/scripts/bootstrap.sh")
  depends_on                  = [aws_iam_role_policy_attachment.ec2_ssm]
  root_block_device {
    volume_size           = var.root_volume_size
    volume_type           = var.root_volume_type
    encrypted             = var.root_volume_encrypted
    delete_on_termination = true
  }
  metadata_options {
    http_endpoint = "enabled"
    http_tokens   = "required"
  }
  tags = {
    Name = var.user_instance_name
  }

  credit_specification {
    cpu_credits = "standard"
  }
}