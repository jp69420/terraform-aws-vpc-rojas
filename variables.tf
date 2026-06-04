variable "vpc_cidr" {
  description = "CIDR block para la VPC"
  type        = string
  default     = "10.1.0.0/16"
}

variable "subnet_cidr" {
  description = "CIDR block para la subnet"
  type        = string
  default     = "10.1.1.0/24"
}

variable "availability_zone" {
  description = "Availability zone donde se creará la subnet"
  type        = string
  default     = "us-east-1a"
}

variable "name_prefix" {
  description = "Prefijo para nombrar los recursos"
  type        = string
  default     = "AUY1105-rojas"
}

variable "ssh_cidr_blocks" {
  description = "Lista de CIDRs permitidos para acceso SSH"
  type        = list(string)
  default     = ["10.1.0.0/16"]
}