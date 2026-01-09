# CCB Tencent Cloud CLB Listener Module (HTTP/HTTPS)
# 腾讯云负载均衡监听器模块（七层协议）
# 支持多规则 + 内置后端绑定

# Create Listener
resource "tencentcloud_clb_listener" "this" {
  # L1 Parameters - Required
  clb_id        = var.clb_id
  listener_name = var.listener_name
  protocol      = var.protocol
  port          = var.port

  # L2 Parameters - Certificate (HTTPS only, must be set when protocol is HTTPS)
  certificate_id       = var.protocol == "HTTPS" ? var.certificate_id : null
  certificate_ssl_mode = var.protocol == "HTTPS" ? var.certificate_ssl_mode : null
  certificate_ca_id    = var.protocol == "HTTPS" && var.certificate_ssl_mode == "MUTUAL" ? var.certificate_ca_id : null
  sni_switch           = var.protocol == "HTTPS" ? var.sni_switch : null

  # L2 Parameters - Scheduling
  scheduler           = var.scheduler
  session_expire_time = var.session_expire_time
  target_type         = var.target_type

  # L3 Parameters - Health Check (configured in listener_rule for HTTP/HTTPS)
  # Health check is configured per rule, not on listener level
}

# Create Listener Rules (dynamic creation for multiple rules)
resource "tencentcloud_clb_listener_rule" "rules" {
  count = length(var.rules)

  # L1 Parameters - Required
  clb_id      = var.clb_id
  listener_id = tencentcloud_clb_listener.this.listener_id
  domain      = var.rules[count.index].domain
  url         = var.rules[count.index].url

  # L2 Parameters - Certificate (inherit from listener)
  certificate_id       = var.certificate_id
  certificate_ssl_mode = var.certificate_ssl_mode
  certificate_ca_id    = var.certificate_ca_id

  # L2 Parameters - Scheduling (inherit from listener)
  scheduler           = var.scheduler
  session_expire_time = var.session_expire_time
  target_type         = var.target_type

  # L2 Parameters - Advanced
  forward_type = var.forward_type
  http2_switch = var.http2_switch

  # L3 Parameters - Health Check
  health_check_switch        = var.health_check_switch
  health_check_interval_time = var.health_check_interval_time
  health_check_health_num    = var.health_check_health_num
  health_check_unhealth_num  = var.health_check_unhealth_num
  health_check_http_code     = var.health_check_http_code
  health_check_http_path     = var.health_check_http_path
  health_check_http_domain   = var.health_check_http_domain
  health_check_http_method   = var.health_check_http_method
}

# Bind Backend Servers to Rules (inline attachment)
# Only creates attachment if backend_ids is not empty
resource "tencentcloud_clb_attachment" "attachments" {
  count = length([for idx, rule in var.rules : idx if length(rule.backend_ids) > 0])

  clb_id      = var.clb_id
  listener_id = tencentcloud_clb_listener.this.listener_id
  rule_id     = tencentcloud_clb_listener_rule.rules[[for idx, rule in var.rules : idx if length(rule.backend_ids) > 0][count.index]].rule_id

  dynamic "targets" {
    for_each = var.rules[[for idx, rule in var.rules : idx if length(rule.backend_ids) > 0][count.index]].backend_ids
    content {
      instance_id = targets.value
      port        = var.rules[[for idx, rule in var.rules : idx if length(rule.backend_ids) > 0][count.index]].backend_port
      weight      = 10 # Default weight
    }
  }
}

