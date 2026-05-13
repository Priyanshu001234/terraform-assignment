# S3 Bucket
resource "aws_s3_bucket" "assignment_bucket" {
  bucket = var.bucket_name

  tags = {
    Name        = "Assignment Bucket"
    Environment = "Dev"
    Project     = "Terraform Assignment"
  }
}

# Security Group
resource "aws_security_group" "assignment_sg" {
  name        = "assignment-security-group"
  description = "Allow SSH and HTTP"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "assignment-sg"
  }
}

# Key Pair
resource "aws_key_pair" "assignment_key" {
  key_name   = "assignment-key"
  public_key = file("~/.ssh/id_rsa.pub")
}

# EC2 Instance
resource "aws_instance" "assignment_server" {
  ami                    = "ami-0e86e20dae9224db8"
  instance_type          = "t3.micro"
  key_name               = aws_key_pair.assignment_key.key_name
  vpc_security_group_ids = [aws_security_group.assignment_sg.id]

  tags = {
    Name        = "Assignment-Server"
    Environment = "Dev"
    Project     = "Terraform Assignment"
   }
}
