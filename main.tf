terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
  required_version = ">= 1.3.0"
}

provider "docker" {
  host = var.docker_host
}

# ── Network ───────────────────────────────────────────────────────────────────
resource "docker_network" "nginx_net" {
  name = var.network_name
}

# ── Volume (データ永続化) ──────────────────────────────────────────────────────
# カスタムHTMLを上書きしないよう、Nginxの「ログデータ」を永続化します
resource "docker_volume" "nginx_data" {
  name = var.volume_name
}

# ── Image (独自イメージのビルド) ───────────────────────────────────────────────
resource "docker_image" "custom_nginx" {
  name = "my-custom-nginx:v1.0"
  
  # my-appフォルダ内のDockerfileを使ってイメージをビルドする指示
  build {
    context    = "${path.cwd}/my-app"
    dockerfile = "Dockerfile"
  }
  keep_locally = var.keep_image_locally
}

# ── Container ─────────────────────────────────────────────────────────────────
resource "docker_container" "nginx" {
  name  = var.container_name
  image = docker_image.custom_nginx.image_id

  restart = var.restart_policy

  ports {
    internal = 80
    external = var.nginx_port
    protocol = "tcp"
  }

  networks_advanced {
    name = docker_network.nginx_net.name
  }

  # Nginxのアクセスログ・エラーログをVolumeに保存して永続化
  volumes {
    volume_name    = docker_volume.nginx_data.name
    container_path = "/var/log/nginx"
  }

  healthcheck {
    test         = ["CMD", "curl", "-f", "http://localhost/"]
    interval     = "30s"
    timeout      = "10s"
    retries      = 5
    start_period = "10s"
  }

  log_driver = "json-file"
  log_opts = {
    max-size = var.log_max_size
    max-file = var.log_max_files
  }

  labels {
    label = "app"
    value = "custom-nginx"
  }
}