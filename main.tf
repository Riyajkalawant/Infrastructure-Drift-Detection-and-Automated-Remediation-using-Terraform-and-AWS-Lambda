provider "aws" {
  region = "ap-south-1"
}

resource "aws_security_group" "drift_sg" {
  name = "drift-detection-sg"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "Drift-SG"
  }
}

resource "aws_instance" "drift_ec2" {
  ami           = "ami-0f559c3642608c138"
  instance_type = "t2.micro"
  key_name = "drift-key"
  security_groups = [aws_security_group.drift_sg.name]

  tags = {
    Name = "Terraform-Drift-EC2"
  }
}

resource "aws_s3_bucket" "drift_bucket" {
  bucket = "terraform-drift-demo-bucket-12345"

  tags = {
    Name = "DriftBucket"
  }
}