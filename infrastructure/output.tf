output "vpc_id" {
  value = module.vpc.vpc_id
}

output "public_subnet_id" {
  value = module.vpc.subnet_id
}


output "ec2_instance_id" {
  value = module.Ec2.instance_id
}

output "ec2_public_ip" {
  value = module.Ec2.public_ip
}

output "ssh_command" {
  value = module.Ec2.ssh_command
}

output "ecr_frontend_url" {
  value = module.ecr.frontend_repository_url
}

output "ecr_backend_url" {
  value = module.ecr.backend_repository_url
}
