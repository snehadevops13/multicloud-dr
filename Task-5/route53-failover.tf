terraform {
  required_version = ">= 1.3.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

# ── Hosted Zone ──────────────────────────────────────────────────────────────

resource "aws_route53_zone" "primary" {
  name = "upgrad.com"

  tags = {
    Name = "upgrad-hosted-zone"
  }
}

# ── Health Check: AWS App Machine ────────────────────────────────────────────

resource "aws_route53_health_check" "aws_app" {
  ip_address        = var.aws_app_public_ip
  port              = 80
  type              = "HTTP"
  resource_path     = "/"
  failure_threshold = 3
  request_interval  = 30

  tags = {
    Name = "aws-app-health-check"
  }
}

# ── Failover DNS Records ─────────────────────────────────────────────────────

resource "aws_route53_record" "app_primary" {
  zone_id = aws_route53_zone.primary.zone_id
  name    = "app.upgrad.com"
  type    = "A"
  ttl     = 60

  failover_routing_policy {
    type = "PRIMARY"
  }

  set_identifier  = "aws-primary"
  health_check_id = aws_route53_health_check.aws_app.id
  records         = [var.aws_app_public_ip]
}

resource "aws_route53_record" "app_secondary" {
  zone_id = aws_route53_zone.primary.zone_id
  name    = "app.upgrad.com"
  type    = "A"
  ttl     = 60

  failover_routing_policy {
    type = "SECONDARY"
  }

  set_identifier = "azure-secondary"
  records        = [var.azure_vm_public_ip]
}
