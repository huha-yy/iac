# modules/ccb-tce-cfs/variables_inputs.tf

# ====================================================================
# L1: 核心参数 (AI 必填，决定拓扑关系)
# ====================================================================

variable "vpc_id" {
  description = "文件系统所属 VPC ID (AI 需引用 ccb-tce-vpc 模块输出)"
  type        = string
}

variable "subnet_id" {
  description = "文件系统挂载点子网 ID (AI 需引用 ccb-tce-vpc-subnet 模块输出)"
  type        = string
}

variable "availability_zone" {
  description = "可用区 (文件系统所在可用区，必须与子网同区)"
  type        = string
}

variable "name" {
  description = "文件系统名称"
  type        = string

  validation {
    condition     = length(var.name) <= 60
    error_message = "Err: 文件系统名称长度不能超过 60 字符。"
  }
}

# ====================================================================
# L2: 约束参数 (有默认值，强校验)
# ====================================================================

variable "protocol" {
  description = "协议类型 (NFS 或 CIFS)"
  type        = string
  default     = "NFS"

  validation {
    condition     = var.protocol == "NFS" || var.protocol == "CIFS"
    error_message = "Err: 协议类型仅允许 'NFS' 或 'CIFS'。"
  }
}
