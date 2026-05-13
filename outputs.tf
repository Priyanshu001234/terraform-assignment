output "ec2_public_ip" {
  description = "Public IP of EC2 instance"
  value       = aws_instance.assignment_server.public_ip
}

output "ec2_instance_id" {
  description = "EC2 Instance ID"
  value       = aws_instance.assignment_server.id
}

output "s3_bucket_name" {
  description = "S3 Bucket Name"
  value       = aws_s3_bucket.assignment_bucket.bucket
}
