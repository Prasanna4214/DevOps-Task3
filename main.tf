terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 2.18"
    }
  }
  required_version = ">= 1.0.0"
}

provider "docker" {
  host = "npipe:////./pipe/docker_engine"
}

resource "docker_image" "nginx" {
  name         = "nginx:latest"
  keep_locally = false
}

resource "docker_container" "nginx_container" {
  name  = "devops_task3_nginx"
  image = docker_image.nginx.name

  ports {
    internal = 80
    external = 8081
  }

  restart = "unless-stopped"
}
