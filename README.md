# quanttide-terraform-toolkit

量潮 Terraform 适配标准库。

## 定位

量潮的 Terraform 适配层：把各产品仓重复的基础设施模式沉淀为可复用的 Terraform 模块，供产品仓按版本引用，避免每个仓各自维护一份资源定义。

- 聚合：范畴轴 `categories/quanttide-toolkit` 的 `adapters/quanttide-terraform-toolkit`

## 模块清单

模块按 Terraform 社区习惯置于 `modules/`：

| 模块 | 版本 | 说明 |
|:--|:--|:--|
| [`aliyun-static-site`](modules/aliyun-static-site) | 0.3.0 | 完整静态站：OSS 桶、CDN、DNS、SPA 回退与 HTTPS |
| [`aliyun-oss-static-site`](modules/aliyun-oss-static-site) | 0.1.0 | 最小 OSS 静态网站桶（保留兼容，新站点用 `aliyun-static-site`） |
| [`aliyun-fc-service`](modules/aliyun-fc-service) | 0.2.1 | FC 3.0 函数、角色、HTTP 触发器 |
| [`aliyun-cdn-auth`](modules/aliyun-cdn-auth) | 0.1.0 | 账号级 CDN 回源私有 OSS 授权（每账号调用一次） |

## 许可

[Apache-2.0](LICENSE)
