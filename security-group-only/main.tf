data "aws_vpc" "default" {
  default = true
}

resource "aws_security_group" "jenkins_sg" {

  name        = "Jenkins-Terraform-SG1"
  description = "Security Group created using Jenkins and Terraform"

  vpc_id = data.aws_vpc.default.id

  # HTTP Access
  ingress {
    description = "Allow HTTP"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # HTTPS Access
  ingress {
    description = "Allow HTTPS"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # Outbound Access
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name        = "Jenkins-Terraform-SG"
    Environment = "Dev"
    CreatedBy   = "Jenkins"
  }
}
