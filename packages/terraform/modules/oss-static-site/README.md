# oss-static-site

阿里云 OSS 静态网站托管桶模块。创建桶并配置 website 托管，关闭“阻止公共访问”，设置公共读 ACL。ACL 显式依赖 `public_access_block`，避免两者同批创建时 ACL 停留在 private。

## 输入

| 名称 | 类型 | 必填 | 默认值 | 说明 |
|:--|:--|:--:|:--|:--|
| `bucket` | `string` | 是 | — | OSS 桶名 |
| `index_document` | `string` | 否 | `index.html` | 网站默认首页 |
| `error_document` | `string` | 否 | `404.html` | 错误页；单页应用路由回退可设为 `index.html` |
| `tags` | `map(string)` | 否 | `{}` | 桶标签 |

## 输出

| 名称 | 说明 |
|:--|:--|
| `bucket` | OSS 桶名 |

## 使用

```hcl
module "site" {
  source = "git::https://github.com/quanttide/quanttide-terraform-toolkit.git//packages/terraform/modules/oss-static-site?ref=main"

  bucket         = "example-site"
  error_document = "404.html"
  tags = {
    project     = "example"
    environment = "prod"
  }
}
```

产品仓引用时把 `ref` 固定到发布 tag（如 `terraform/v0.1.0`），不跟随 `main` 漂移。

## 许可

Apache-2.0
