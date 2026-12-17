variable "bucket" {
  description = "OSS 桶名"
  type        = string
}

variable "index_document" {
  description = "静态网站默认首页"
  type        = string
  default     = "index.html"
}

variable "error_document" {
  description = "静态网站错误页；单页应用路由回退可设为 index.html"
  type        = string
  default     = "404.html"
}

variable "tags" {
  description = "桶标签"
  type        = map(string)
  default     = {}
}
