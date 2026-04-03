output "alb_dns_name" {
  description = "DNS name of the Application Load Balancer"
  value       = module.loadbalancer.alb_dns_name
}

output "listener_arn" {
  description = "ARN of the HTTP listener used for manual traffic shifts"
  value       = module.loadbalancer.listener_arn
}

output "blue_target_group_arn" {
  description = "ARN of the blue target group"
  value       = module.loadbalancer.blue_tg_arn
}

output "green_target_group_arn" {
  description = "ARN of the green target group"
  value       = module.loadbalancer.green_tg_arn
}

output "vpc_id" {
  description = "VPC ID"
  value       = module.networking.vpc_id
}
