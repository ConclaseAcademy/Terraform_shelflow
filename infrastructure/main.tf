
# Availability zone
data "aws_availability_zones" "available" {
  state = "available"
}

# 1. VPC
module "vpc" {
  source = "./modules/vpc"

  project_name      = var.project_name
  vpc_cidr          = var.vpc_cidr
  subnet_cidr       = var.public_subnet_cidr
  availability_zone = data.aws_availability_zones.available.names[0]
}


# 6. ECR
module "ecr" {
  source = "./modules/ecr"

  project_name             = var.project_name
  frontend_repository_name = var.frontend_repository_name
  backend_repository_name  = var.backend_repository_name
}


# 7. IAM
module "iam_ec2" {
  source = "./modules/iam_ec2"

  project_name = var.project_name
}

# 8. EC2
module "Ec2" {
  source = "./modules/Ec2"

  project_name          = var.project_name
  instance_type         = var.instance_type
  vpc_id                = module.vpc.vpc_id
  subnet_id             = module.vpc.subnet_id
  instance_profile_name = module.iam_ec2.instance_profile_name
}
