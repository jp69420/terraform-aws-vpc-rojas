# Ejemplo de uso - terraform-aws-vpc-rojas

## Descripción
Este ejemplo muestra cómo utilizar el módulo terraform-aws-vpc-rojas
para crear una VPC, subnet y security group en AWS.

## Requisitos
- Terraform >= 1.0.0
- Credenciales de AWS configuradas

## Cómo usar este ejemplo

1. Clona el repositorio
2. Entra a la carpeta examples
3. Ejecuta los siguientes comandos:

```bash
terraform init
terraform plan
terraform apply
```

## Lo que se creará
- Una VPC con CIDR 10.1.0.0/16
- Una subnet con CIDR 10.1.1.0/24
- Un security group con acceso SSH