# CloudIaC 模块与Schema仓库

这是 CloudIaC NG (Next Generation) 的 IaC 模块和 Schema 定义仓库。

## 📦 仓库内容

### 1. Terraform 模块

位于 `modules/` 目录下，按云服务商分类组织：

- **tencentcloud/** - 腾讯云企业版 (TCE) 模块
  - 17个核心基础设施模块
  - 涵盖计算、网络、存储、负载均衡等资源

### 2. Schema 定义

位于 `schemas/` 目录下，定义模块间的依赖关系和参数结构：

- **tencentcloud/master_schema16.json** - TCE模块全局依赖图
  - 定义16个模块的DAG依赖关系
  - 包含每个模块的L1/L2/L3参数定义

## 🗂️ 目录结构

```
iac/
├── modules/
│   └── tencentcloud/              # 腾讯云模块
│       ├── ccb-tce-vpc/           # VPC 模块（基础模块）
│       ├── ccb-tce-subnet/        # 子网模块（基础模块）
│       ├── ccb-tce-cvm/           # 云服务器模块（组合模块）
│       ├── ccb-tce-clb/           # 负载均衡模块
│       ├── ccb-tce-cos/           # 对象存储模块
│       ├── ccb-tce-cbs/           # 云硬盘模块
│       ├── ccb-tce-eip/           # 弹性公网IP模块
│       ├── ccb-tce-nat_gateway/   # NAT网关模块
│       ├── ccb-tce-security_group/ # 安全组模块
│       ├── ccb-tce-route_table/   # 路由表模块
│       ├── ccb-tce-vpc_acl/       # 网络ACL模块
│       ├── ccb-tce-eni/           # 弹性网卡模块
│       ├── ccb-tce-cfs/           # 文件存储模块
│       ├── ccb-tce-dc_gateway/    # 专线网关模块
│       ├── ccb-tce-listener/      # 监听器模块（基础）
│       ├── ccb-tce-listener_http_https/  # HTTP/HTTPS监听器
│       └── ccb-tce-listener_tcp_udp/     # TCP/UDP监听器
│
└── schemas/
    └── tencentcloud/
        └── master_schema16.json   # 全局依赖图和参数定义

```

## 🧩 模块分类

### 基础模块 (L1)
无依赖或仅依赖VPC，可独立创建：
- `ccb-tce-vpc` - 虚拟私有云
- `ccb-tce-subnet` - 子网
- `ccb-tce-security_group` - 安全组
- `ccb-tce-cos` - 对象存储

### 组合模块 (L2)
依赖其他模块，组合使用：
- `ccb-tce-cvm` - 依赖 vpc, subnet, security_group
- `ccb-tce-clb` - 依赖 vpc, subnet
- `ccb-tce-nat_gateway` - 依赖 vpc, subnet, eip

## 🔗 参数层级

每个模块包含三层参数：

- **L1参数** - 必填，无默认值（inputs）
- **L2参数** - 可选，有默认值（inputs with defaults）
- **L3参数** - 平台锁定参数（fixed/system limits）

## 📋 模块文件结构

标准模块包含以下文件：

```
ccb-tce-xxx/
├── main.tf              # 主资源定义
├── variables_inputs.tf  # L1/L2参数定义
├── variables_fixed.tf   # L3固定参数
├── outputs.tf           # 输出值定义
└── versions.tf          # Provider版本要求
```

## 🚀 使用方法

### 在 CloudIaC NG 中使用

CloudIaC NG 会自动从此仓库拉取模块：

1. 配置 `.env` 文件中的 Git 仓库地址
2. Store 服务启动时自动同步模块
3. 通过 Store UI 浏览和选择模块
4. Engine 执行时自动引用模块源代码

### 直接使用模块

也可以在 Terraform 中直接引用：

```hcl
module "vpc" {
  source = "git::https://github.com/huha-yy/iac.git//modules/tencentcloud/ccb-tce-vpc?ref=v1.0.0"

  # L1 参数
  vpc_name = "my-vpc"
  vpc_cidr = "10.0.0.0/16"
}
```

## 📊 依赖关系

模块间的依赖关系定义在 `schemas/tencentcloud/master_schema16.json` 中。

例如，`ccb-tce-cvm` 模块依赖：
- `ccb-tce-vpc` - 提供网络环境
- `ccb-tce-subnet` - 提供子网
- `ccb-tce-security_group` - 提供安全策略

CloudIaC NG 会根据依赖图自动排序执行。

## 🔖 版本管理

使用 Git 标签进行版本管理：

- `v1.0.0` - 初始版本（17个TCE模块 + master_schema16）
- `v1.1.0` - 未来更新...

## 📝 贡献指南

### 添加新模块

1. 在 `modules/tencentcloud/` 下创建模块目录
2. 编写标准的 Terraform 文件（main.tf, variables_*.tf, outputs.tf）
3. 更新 `schemas/tencentcloud/master_schema16.json` 添加依赖关系
4. 提交 Pull Request

### 修改现有模块

1. 修改对应模块的 .tf 文件
2. 如有依赖变更，更新 master_schema
3. 更新版本号（git tag）
4. 提交 Pull Request

## 🔧 相关项目

- [CloudIaC NG](https://github.com/your-org/cloudiac-ng) - 主应用仓库
- [CloudIaC Templates](https://github.com/your-org/cloudiac-templates) - 用户模板仓库（可选）

## 📄 许可证

MIT License

---

**维护者**: CloudIaC Team
**最后更新**: 2026-01-09
