# Outputs
# 输出值

output "clb_id" {
  description = "The ID of the CLB instance (for backend attachment)"
  value       = var.clb_id
}

output "listener_id" {
  description = "The ID of the CLB listener"
  value       = tencentcloud_clb_listener.this.listener_id
}

output "listener_name" {
  description = "The name of the CLB listener"
  value       = tencentcloud_clb_listener.this.listener_name
}

output "protocol" {
  description = "The protocol of the listener (HTTP or HTTPS)"
  value       = tencentcloud_clb_listener.this.protocol
}

output "port" {
  description = "The port of the listener"
  value       = tencentcloud_clb_listener.this.port
}

output "rule_ids" {
  description = "List of all listener rule IDs (⚠️ L7 backend binding required)"
  value       = [for rule in tencentcloud_clb_listener_rule.rules : rule.rule_id]
}

output "rules_info" {
  description = "Detailed information about all forwarding rules"
  value = [
    for idx, rule in tencentcloud_clb_listener_rule.rules : {
      rule_id       = rule.rule_id
      domain        = rule.domain
      url           = rule.url
      scheduler     = rule.scheduler
      backend_count = length(var.rules[idx].backend_ids)
    }
  ]
}

output "scheduler" {
  description = "The scheduling method"
  value       = var.scheduler
}

output "health_check_switch" {
  description = "Health check status"
  value       = var.health_check_switch
}

