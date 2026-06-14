# ── Docker Provider ───────────────────────────────────────────────────────────
variable "docker_host" {
  description = <<-EOT
    Docker デーモンのソケットパス
    Linux/Mac : unix:///var/run/docker.sock
    Windows   : npipe:////./pipe/docker_engine
  EOT
  type        = string
  default     = "unix:///var/run/docker.sock"
}

# ── Nginx イメージ ────────────────────────────────────────────────────────────
variable "nginx_version" {
  description = "Nginx Docker image tag (例: latest, 1.25.3)"
  type        = string
  default     = "latest"
}

variable "keep_image_locally" {
  description = "terraform destroy 後もローカルイメージを保持するか"
  type        = bool
  default     = true
}

# ── ネットワーク / コンテナ名 ─────────────────────────────────────────────────
variable "container_name" {
  description = "起動するコンテナ名"
  type        = string
  default     = "nginx-server"
}

variable "network_name" {
  description = "Docker ネットワーク名"
  type        = string
  default     = "nginx_network"
}

variable "volume_name" {
  description = "データ永続化ボリューム名"
  type        = string
  default     = "nginx_html_data"
}

# ── ポート ────────────────────────────────────────────────────────────────────
variable "nginx_port" {
  description = "ホスト側の公開ポート番号"
  type        = number
  default     = 8000

  validation {
    condition     = var.nginx_port >= 1024 && var.nginx_port <= 65535
    error_message = "nginx_port は 1024〜65535 の範囲で指定してください。"
  }
}

# ── コンテナ再起動ポリシー ────────────────────────────────────────────────────
variable "restart_policy" {
  description = "コンテナ再起動ポリシー (no / always / on-failure / unless-stopped)"
  type        = string
  default     = "unless-stopped"

  validation {
    condition     = contains(["no", "always", "on-failure", "unless-stopped"], var.restart_policy)
    error_message = "restart_policy は no / always / on-failure / unless-stopped のいずれかを指定してください。"
  }
}

# ── ログ設定 ──────────────────────────────────────────────────────────────────
variable "log_max_size" {
  description = "JSON ログファイルの最大サイズ (例: 10m)"
  type        = string
  default     = "10m"
}

variable "log_max_files" {
  description = "保持するログファイル数"
  type        = string
  default     = "3"
}