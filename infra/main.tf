module "network" {
  source     = "./modules/network"
  deploy_app = var.deploy_app
}

module "security" {
  source = "./modules/security"
  vpc_id = module.network.vpc_id
}

module "ecs" {
  source = "./modules/ecs"

  private_subnet_ids = module.network.private_subnet_ids
  ecs_sg_id          = module.security.ecs_sg_id
  target_group_arn   = var.deploy_app ? module.alb[0].target_group_arn : null
  ecr_repository_url = aws_ecr_repository.app.repository_url
  deploy_app         = var.deploy_app
}

module "alb" {
  source = "./modules/alb"
  count  = var.deploy_app ? 1 : 0

  vpc_id            = module.network.vpc_id
  public_subnet_ids = module.network.public_subnet_ids
  alb_sg_id         = module.security.alb_sg_id
  certificate_arn   = aws_acm_certificate_validation.app.certificate_arn
}
