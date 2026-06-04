output "vpc_id" {
  description = "ID de la VPC creada"
  value       = aws_vpc.this.id
}

output "subnet_ids" {
  description = "Lista de IDs de las subnets creadas"
  value       = aws_subnet.this[*].id
}

output "security_group_id" {
  description = "ID del security group creado"
  value       = aws_security_group.this.id
}