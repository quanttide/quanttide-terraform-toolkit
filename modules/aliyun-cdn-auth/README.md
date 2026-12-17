# aliyun-cdn-auth

账号级 CDN 回源私有 OSS 授权模块：创建 `AliyunCDNAccessingPrivateOSSRole` 角色与 `AliyunCDNAccessingPrivateOSSRolePolicy` 策略并完成绑定。全账号只需调用一次，多个站点共享。

## 输出

| 名称 | 说明 |
|:--|:--|
| `role_name` | RAM 角色名 |
| `policy_name` | RAM 策略名 |

## 使用

```hcl
module "cdn_auth" {
  source = "git::https://github.com/quanttide/quanttide-terraform-toolkit.git//modules/aliyun-cdn-auth?ref=aliyun-cdn-auth/v0.1.0"
}
```

## 许可

Apache-2.0
