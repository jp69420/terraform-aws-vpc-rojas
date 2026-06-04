module "vpc" {
  source            = "../"
  vpc_cidr          = "10.1.0.0/16"
  subnet_cidr       = "10.1.1.0/24"
  availability_zone = "us-east-1a"
  name_prefix       = "AUY1105-rojas"
  ssh_cidr_blocks   = ["10.1.0.0/16"]
}

output "vpc_id" {
  value = module.vpc.vpc_id
}

output "subnet_ids" {
  value = module.vpc.subnet_ids
}

output "security_group_id" {
  value = module.vpc.security_group_id
}