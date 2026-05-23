output "hosted_zone_id" {
  value = aws_route53_zone.primary.zone_id
}

output "name_servers" {
  description = "NS records — update your domain registrar with these"
  value       = aws_route53_zone.primary.name_servers
}

output "health_check_id" {
  value = aws_route53_health_check.aws_app.id
}
