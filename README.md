# quanttide-terraform-toolkit

量潮 Terraform 适配标准库。

## 定位

量潮的 Terraform 适配层：把各产品仓重复的基础设施模式沉淀为可复用的 Terraform 模块，供产品仓按版本引用，避免每个仓各自维护一份资源定义。

- 聚合：范畴轴 `categories/quanttide-toolkit` 的 `adapters/quanttide-terraform-toolkit`

## 模块清单

模块按 Terraform 社区习惯置于 `modules/`：

| 模块 | 版本 | 说明 |
|:--|:--|:--|
| [`aliyun-oss-static-site`](modules/aliyun-oss-static-site) | 0.1.0 | 阿里云 OSS 静态网站托管桶：website 托管、关闭阻止公共访问、公共读 ACL |

## 许可

[Apache-2.0](LICENSE)
