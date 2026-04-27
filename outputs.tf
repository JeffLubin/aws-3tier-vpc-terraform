output "vpc_id" {
  description = "ID of the VPC."
  value       = aws_vpc.main.id
}

output "vpc_cidr" {
  description = "CIDR block of the VPC."
  value       = aws_vpc.main.cidr_block
}

output "web_subnet_ids" {
  description = "IDs of the public web subnets."
  value       = aws_subnet.web[*].id
}

output "app_subnet_ids" {
  description = "IDs of the private app subnets."
  value       = aws_subnet.app[*].id
}

output "db_subnet_ids" {
  description = "IDs of the private db subnets."
  value       = aws_subnet.db[*].id
}

output "nat_gateway_ip" {
  description = "Public Elastic IP address assigned to the NAT Gateway."
  value       = aws_eip.nat.public_ip
}

output "igw_id" {
  description = "ID of the Internet Gateway."
  value       = aws_internet_gateway.main.id
}

output "web_sg_id" {
  description = "ID of the web tier security group."
  value       = aws_security_group.web.id
}

output "app_sg_id" {
  description = "ID of the app tier security group."
  value       = aws_security_group.app.id
}

output "db_sg_id" {
  description = "ID of the db tier security group."
  value       = aws_security_group.db.id
}

output "web_instance_id" {
  description = "ID of the web EC2 instance."
  value       = aws_instance.web.id
}

output "web_instance_public_ip" {
  description = "Public IP address of the web EC2 instance."
  value       = aws_instance.web.public_ip
}

output "web_instance_public_dns" {
  description = "Public DNS name of the web EC2 instance."
  value       = aws_instance.web.public_dns
}

output "web_instance_private_ip" {
  description = "Private IP address of the web EC2 instance."
  value       = aws_instance.web.private_ip
}

output "ami_id" {
  description = "ID of the selected Amazon Linux 2 AMI."
  value       = data.aws_ami.amazon_linux_2.id
}

output "rds_endpoint" {
  description = "Endpoint DNS name of the RDS MySQL instance."
  value       = aws_db_instance.main.endpoint
}

output "rds_port" {
  description = "Port used by the RDS MySQL instance."
  value       = aws_db_instance.main.port
}

output "rds_database_name" {
  description = "Name of the RDS MySQL database."
  value       = aws_db_instance.main.db_name
}

output "rds_username" {
  description = "Master username for the RDS MySQL instance."
  value       = aws_db_instance.main.username
}

output "rds_password" {
  description = "Generated master password for the RDS MySQL instance."
  value       = random_password.db_master.result
  sensitive   = true
}
