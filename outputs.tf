# ── アクセス情報 ──────────────────────────────────────────────────────────────
output "nginx_url" {
  description = "Nginx アクセス URL"
  value       = "http://localhost:${var.nginx_port}"
}

# ── コンテナ情報 ──────────────────────────────────────────────────────────────
output "container_id" {
  description = "起動したコンテナの ID"
  value       = docker_container.nginx.id
}

output "container_name" {
  description = "コンテナ名"
  value       = docker_container.nginx.name
}

output "container_status" {
  description = "コンテナの現在の状態"
  value       = docker_container.nginx.exit_code == null ? "running" : "stopped (exit: ${docker_container.nginx.exit_code})"
}

# ── イメージ情報 ──────────────────────────────────────────────────────────────
output "image_id" {
  description = "使用している Docker イメージ ID"
  value       = docker_image.custom_nginx.image_id
}

output "image_name" {
  description = "使用している Docker イメージ名"
  value       = docker_image.custom_nginx.name
}

# ── ネットワーク情報 ──────────────────────────────────────────────────────────
output "network_id" {
  description = "Docker ネットワーク ID"
  value       = docker_network.nginx_net.id
}

output "network_name" {
  description = "Docker ネットワーク名"
  value       = docker_network.nginx_net.name
}

# ── ボリューム情報 ────────────────────────────────────────────────────────────
output "volume_name" {
  description = "データ永続化ボリューム名"
  value       = docker_volume.nginx_data.name
}

output "volume_mountpoint" {
  description = "ホスト上のボリューム実体パス"
  value       = docker_volume.nginx_data.mountpoint
}