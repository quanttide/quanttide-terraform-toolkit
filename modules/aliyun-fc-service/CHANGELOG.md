# Changelog

## [Unreleased]

## [0.2.1] - 2026-12-18

### Fixed

- HTTP 触发器补齐 `PATCH` 方法并显式设置 `disableURLInternet = false`，与已有 FC 触发器保持一致。
- 函数忽略 `log_config` 的平台默认回填，避免无意义的永久 diff。

## [0.2.0] - 2026-12-18

### Added

- 新增 `http_url` 输出，返回 HTTP 触发器的 `url_internet` 公网地址。

## [0.1.0] - 2026-12-18

### Added

- 从 `quanttide-platform/manifests/terraform/modules/fc` 迁入 `aliyun-fc-service` 模块。
