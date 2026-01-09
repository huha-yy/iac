# ====================================================================
# L1: AI 必须根据业务意图设置的参数
# ====================================================================

variable "availability_zone" {
  description = "可用区名称 (e.g., ap-beijing-1)"
  type        = string

  validation {
    condition     = trimspace(var.availability_zone) != ""
    error_message = "Err: 必须提供合法的可用区名称。"
  }
}

variable "subnet_id" {
  description = "子网实例 ID (需引用 ccb-tce-subnet 模块输出)"
  type        = string

  validation {
    condition     = trimspace(var.subnet_id) != ""
    error_message = "Err: subnet_id 不能为空。"
  }
}

variable "image_id" {
  description = "镜像 ID (e.g., img-xxxxxx)"
  type        = string

  validation {
    condition     = trimspace(var.image_id) != ""
    error_message = "Err: image_id 不能为空。"
  }
}

variable "security_groups" {
  description = "安全组 ID 集合"
  type        = set(string)

  validation {
    condition     = length(var.security_groups) > 0
    error_message = "Err: 至少要指定一个安全组。"
  }
}

variable "vpc_id" {
  description = "VPC 实例 ID（可选，指定时必须与 subnet_id 匹配）"
  type        = string
  default     = ""

  validation {
    condition     = var.vpc_id == "" || trimspace(var.vpc_id) != ""
    error_message = "Err: vpc_id 不能为空字符串（留空表示不显式指定）。"
  }
}

# ====================================================================
# L2: 有默认值，AI 可调节
# ====================================================================

variable "instance_name" {
  description = "实例名称 (最长60字符)"
  type        = string
  default     = "ccb-vm-instance"

  validation {
    condition     = length(var.instance_name) > 0 && length(var.instance_name) <= 60
    error_message = "Err: 实例名称长度必须在 1-60 字符之间。"
  }
}

variable "instance_type" {
  description = "机型规格 (默认 S5.MEDIUM4 - 2C4G)"
  type        = string
  default     = "S5.MEDIUM4"

  validation {
    condition     = can(regex("^(S5|S2|IT5|SA2)\\.", var.instance_type))
    error_message = "Err: 不支持的机型。仅支持 S5, S2, IT5, SA2 系列。"
  }
}

variable "system_disk_size" {
  description = "系统盘大小 (GB)，默认 50GB"
  type        = number
  default     = 50

  validation {
    condition     = var.system_disk_size >= 50
    error_message = "Err: 系统盘至少需要 50GB。"
  }
}

variable "tags" {
  description = "业务标签"
  type        = map(string)
  default     = {}

  validation {
    condition     = alltrue([for k in keys(var.tags) : length(trimspace(k)) > 0])
    error_message = "Err: 标签键不能为空。"
  }
}

