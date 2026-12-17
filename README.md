# quanttide-terraform-toolkit

量潮 Terraform 适配标准库。

## 定位

量潮的 Terraform 适配层：把各产品仓重复的基础设施模式沉淀为可复用的 Terraform 模块，供产品仓按版本引用，避免每个仓各自维护一份资源定义。

- 聚合：范畴轴 `categories/quanttide-toolkit` 的 `adapters/quanttide-terraform-toolkit`

## 包清单

按工具分置于 `packages/`：

| 工具 | 包 | 说明 |
|:--|:--|:--|
| Terraform | [`packages/terraform`](packages/terraform) | 可复用 Terraform 模块（当前含 `oss-static-site`） |

## 许可

[Apache-2.0](LICENSE)
