# Changelog

## [Unreleased]

## [0.3.0] - 2026-12-18

### Added

- 新增 `bucket_acl` 变量，可为已有桶接管 ACL（如 `private`）。

### Fixed

- `back_to_origin_url_rewrite` 配置补 `sequence = "1"`，消除与 API 返回的永久 diff。

## [0.2.0] - 2026-12-18

### Added

- 新增 `index_document`、`error_document`、`spa_fallback_source_url` 变量，支持按站点定制静态托管与回退规则。

## [0.1.0] - 2026-12-18

### Added

- 从 `quanttide-platform/manifests/terraform/modules/static-site` 迁入 `aliyun-static-site` 模块。
