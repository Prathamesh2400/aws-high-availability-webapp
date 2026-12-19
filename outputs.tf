output "alb_dns_name" {
  description = "DNS name of the public Application Load Balancer."
  value       = aws_lb.web.dns_name
}

output "vpc_id" {
  value = aws_vpc.main.id
}

output "autoscaling_group_name" {
  value = aws_autoscaling_group.web.name
}
