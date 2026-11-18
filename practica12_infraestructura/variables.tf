variable "region" {
  description = "Región AWS donde se crea la infraestructura de práctica."
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Nombre del proyecto usado en las etiquetas."
  type        = string
  default     = "LaCostena-Reportes"
}

variable "environment" {
  description = "Ambiente lógico aislado de la práctica."
  type        = string
  default     = "p12"
}

variable "vpc_cidr" {
  description = "Bloque CIDR de la VPC aislada."
  type        = string
  default     = "10.245.0.0/16"
}

variable "private_subnet_a_cidr" {
  description = "Bloque CIDR de la subred privada de us-east-1a."
  type        = string
  default     = "10.245.1.0/24"
}

variable "private_subnet_c_cidr" {
  description = "Bloque CIDR de la subred privada de us-east-1c."
  type        = string
  default     = "10.245.2.0/24"
}

variable "availability_zone_a" {
  description = "Primera zona de disponibilidad."
  type        = string
  default     = "us-east-1a"
}

variable "availability_zone_c" {
  description = "Segunda zona de disponibilidad."
  type        = string
  default     = "us-east-1c"
}

variable "tag_revision" {
  description = "Valor para demostrar una actualización en sitio."
  type        = string
  default     = "revision-1"
}
