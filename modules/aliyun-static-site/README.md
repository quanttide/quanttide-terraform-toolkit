# aliyun-static-site

阿里云静态站点模块：OSS 桶、CDN 域名、DNS CNAME、SPA 回退、HTTPS 强制与私有 OSS 回源鉴权。私有回源鉴权依赖账号级的 `aliyun-cdn-auth` 模块（全账号调用一次）。

## 输入

| 名称 | 类型 | 必填 | 默认值 | 说明 |
|:--|:--|:--:|:--|:--|
| `name` | `string` | 是 | — | 资源前缀（site / studio / docs） |
| `domain` | `string` | 是 | — | CDN 域名 |
| `bucket` | `string` | 是 | — | OSS 桶名 |
| `root_domain` | `string` | 否 | `quanttide.com` | 根域名，用于推导 DNS rr |
| `project` | `string` | 否 | `""` | 项目名（标签） |
| `environment` | `string` | 否 | `prod` | 环境 |
| `region` | `string` | 否 | `cn-hangzhou` | 阿里云地域 |
| `resource_group_id` | `string` | 否 | `""` | 系统级资源组 ID |
| `enable_spa_fallback` | `bool` | 否 | `true` | 是否配置 SPA 回退改写 |
| `enable_private_back` | `bool` | 否 | `true` | 是否开启私有 OSS 回源鉴权 |
| `enable_https` | `bool` | 否 | `true` | 是否强制 HTTPS |
| `index_document` | `string` | 否 | `index.html` | 网站默认首页 |
| `error_document` | `string` | 否 | `index.html` | 网站错误页 |
| `spa_fallback_source_url` | `string` | 否 | 见模块默认值 | SPA 回退改写的源路径正则；设为 `^/$` 时只改写根路径 |
| `bucket_acl` | `string` | 否 | `""` | OSS 桶 ACL；留空不单独管理，接管已有桶时可设为 `private` |

## 输出

| 名称 | 说明 |
|:--|:--|
| `bucket` | OSS 桶名 |
| `domain` | CDN 域名 |
| `cdn_domain` | CDN 域名详情 |
| `cdn_cname` | CDN CNAME |
| `host_record` | DNS rr |

## 说明

- SSL 证书内容不进 Terraform，复用 `*.quanttide.com` 泛域名证书或由 acme.sh 单独绑定
- 私有 OSS 回源鉴权依赖 `aliyun-cdn-auth` 创建的账号级角色，不需要时可关闭 `enable_private_back`

## 使用

```hcl
module "site" {
  source  = "git::https://github.com/quanttide/quanttide-terraform-toolkit.git//modules/aliyun-static-site?ref=aliyun-static-site/v0.1.0"
  name    = "site"
  domain  = "example.cloud.quanttide.com"
  bucket  = "qtcloud-example-site"
  project = "qtcloud"
}
```

## 许可

Apache-2.0
