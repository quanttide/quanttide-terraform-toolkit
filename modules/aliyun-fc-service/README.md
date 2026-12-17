# aliyun-fc-service

阿里云 Function Compute 3.0（custom-container）服务模块：FC 默认角色、VPC 网络接口策略挂载、函数与 HTTP 触发器。

## 输入

| 名称 | 类型 | 必填 | 默认值 | 说明 |
|:--|:--|:--:|:--|:--|
| `name` | `string` | 是 | — | 应用/服务名（资源命名前缀） |
| `description` | `string` | 否 | `""` | 函数描述 |
| `image` | `string` | 是 | — | 容器镜像 |
| `port` | `number` | 否 | `8080` | 容器监听端口 |
| `cpu` | `number` | 否 | `0.5` | CPU（vCPU） |
| `memory_size` | `number` | 否 | `512` | 内存（MB） |
| `timeout` | `number` | 否 | `60` | 函数超时（秒） |
| `environment_variables` | `map(string)` | 否 | `{}` | 环境变量（明文进 tfstate） |
| `region` | `string` | 否 | `cn-hangzhou` | 阿里云地域 |
| `project` | `string` | 否 | `""` | 项目名（标签） |
| `environment` | `string` | 否 | `prod` | 环境 |
| `resource_group_id` | `string` | 否 | `""` | 系统级资源组 ID |
| `vpc_id` | `string` | 否 | `""` | VPC ID |
| `vswitch_ids` | `list(string)` | 否 | `[]` | 交换机 ID 列表 |
| `security_group_id` | `string` | 否 | `""` | 安全组 ID |

## 输出

| 名称 | 说明 |
|:--|:--|
| `function_name` | FC 函数名 |
| `role_arn` | FC 默认角色 ARN |
| `trigger_url` | HTTP 触发器 URL |
| `http_url` | HTTP 触发器公网地址（url_internet） |

## 使用

```hcl
module "provider" {
  source = "git::https://github.com/quanttide/quanttide-terraform-toolkit.git//modules/aliyun-fc-service?ref=aliyun-fc-service/v0.1.0"
  name   = "qtcloud-prod"
  image  = "registry.cn-hangzhou.aliyuncs.com/quanttide/qtcloud-provider:latest"
  environment_variables = {
    LISTEN_ADDR = ":8080"
  }
}
```

## 许可

Apache-2.0
