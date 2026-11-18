output "vpc_id" {
  description = "ID de la VPC aislada creada por la práctica."
  value       = aws_vpc.practice.id
}

output "private_subnet_ids" {
  description = "IDs de las dos subredes privadas."
  value       = [aws_subnet.private_a.id, aws_subnet.private_c.id]
}

output "region" {
  description = "Región AWS de despliegue."
  value       = var.region
}
