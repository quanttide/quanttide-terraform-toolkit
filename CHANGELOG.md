# Changelog

## [Unreleased]

- 移除已由 `aliyun-static-site` 取代的 `aliyun-oss-static-site` 模块目录（旧 tag 保留）。
- `aliyun-fc-service` 0.2.1：HTTP 触发器补齐 `PATCH` 并忽略 `log_config` 默认回填。
- `aliyun-fc-service` 0.2.0：新增 `http_url` 输出。
- `aliyun-static-site` 0.3.0：新增 `bucket_acl` 变量并在根路径改写配置补 `sequence`。
- `aliyun-static-site` 0.2.0：新增 `index_document`、`error_document`、`spa_fallback_source_url` 变量。
- 迁入 `aliyun-static-site`、`aliyun-fc-service`、`aliyun-cdn-auth` 模块（来自 `quanttide-platform` 的 `static-site` / `fc` / `cdn-auth`）。

## [0.1.0] - 2026-12-18

### Added

- 初始化 Terraform 适配标准库：新增 `modules/aliyun-oss-static-site` 模块。
