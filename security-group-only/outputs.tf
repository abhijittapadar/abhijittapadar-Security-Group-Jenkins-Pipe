output "security_group_id" {
  description = "Created Security Group ID"
  value       = aws_security_group.jenkins_sg.id
}

output "security_group_name" {
  description = "Created Security Group Name"
  value       = aws_security_group.jenkins_sg.name
}

output "vpc_id" {
  description = "Default VPC ID"
  value       = data.aws_vpc.default.id
}
