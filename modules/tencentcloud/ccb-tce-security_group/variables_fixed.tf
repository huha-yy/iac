variable "project_id" {
  description = "[Fixed] 默认项目 ID (0 代表默认项目)"
  type        = number
  default     = 0
}

# 可以在这里定义一些强制的隐形规则，比如是否开启日志等（视 TCE 版本支持情况）