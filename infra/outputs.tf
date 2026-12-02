output "alb_dns_name" {
  value       = var.deploy_app ? module.alb[0].alb_dns_name : null
  description = "Public DNS name of the Application Load Balancer"
}