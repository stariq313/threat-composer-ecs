variable "private_subnet_ids" {
  type        = list(string)
  description = "IDs of the private subnets where ECS tasks will run"
}

variable "ecs_sg_id" {
  type        = string
  description = "Security group ID assigned to ECS tasks"
}

variable "target_group_arn" {
  type        = string
  description = "Connects ECS service to ALB target group"
}

variable "ecr_repository_url" {
  type        = string
  description = "ECR repository URL used to pull the application image"
}

variable "deploy_app" {
  type        = bool
  description = "Whether to deploy the ECS Fargate service"
}