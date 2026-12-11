
module "vpc" {
  source = "./modules/vpc"
}

module "security_group" {
  source = "./modules/security-group"

  vpc_id = module.vpc.vpc_id
}

module "ec2" {
  source = "./modules/ec2"

  ami_id               = "ami-02254f23edf01d2b6"
  instance_type        = var.instance_type
  subnet_id            = module.vpc.public_subnet_id
  security_group_id    = module.security_group.security_group_id
  key_name             = "CloudSphere-Key"
  iam_instance_profile = "CloudSphere-EC2-Role"
  instance_name        = "CloudSphere-Web-Server-01"
}
