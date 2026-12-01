output "alb_dns_name" {
  description = "Public DNS name of the ALB"
  value       = aws_lb.main.dns_name
}

output "target_group_arn" {
  value       = aws_lb_target_group.ecs.arn
  description = "ARN of the ECS target group"

  depends_on = [aws_lb_listener.https]
}