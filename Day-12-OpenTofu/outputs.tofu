output "instance_id" {
  description = "Created EC2 instance ID"
  value       = aws_instance.name.id
}

output "public_ip" {
  description = "Created EC2 public IP"
  value       = aws_instance.name.public_ip
}

output "instance_type" {
  description = "EC2 instance type"
  value       = aws_instance.name.instance_type
}