# terraform-aws-vpc-rojas

## Descripción
Módulo de Terraform para la creación de infraestructura de red en AWS, incluyendo VPC, subnet y security group.

## Objetivos
- Crear una VPC con un CIDR block configurable.
- Crear una subnet dentro de la VPC.
- Crear un security group que permita tráfico SSH entrante.

## Uso básico
```hcl
module "vpc" {
  source            = "github.com/TuUsuario/terraform-aws-vpc-rojas"
  vpc_cidr          = "10.1.0.0/16"
  subnet_cidr       = "10.1.1.0/24"
  availability_zone = "us-east-1a"
  name_prefix       = "AUY1105-rojas"
  ssh_cidr_blocks   = ["10.1.0.0/16"]
}
```

## Variables

| Nombre | Descripción | Tipo | Default |
|--------|-------------|------|---------|
| vpc_cidr | CIDR block para la VPC | string | 10.1.0.0/16 |
| subnet_cidr | CIDR block para la subnet | string | 10.1.1.0/24 |
| availability_zone | Availability zone de la subnet | string | us-east-1a |
| name_prefix | Prefijo para nombrar recursos | string | AUY1105-rojas |
| ssh_cidr_blocks | CIDRs permitidos para SSH | list(string) | ["10.1.0.0/16"] |

## Outputs

| Nombre | Descripción |
|--------|-------------|
| vpc_id | ID de la VPC creada |
| subnet_ids | ID de la subnet creada |
| security_group_id | ID del security group creado |

## Dependencias
- Terraform >= 1.0.0
- AWS Provider ~> 5.0
- Credenciales AWS configuradas con permisos para VPC, Subnets y Security Groups

## Recursos creados
- `aws_vpc` - Red virtual privada
- `aws_subnet` - Subnets dentro de la VPC (soporta múltiples)
- `aws_security_group` - Grupo de seguridad con acceso SSH