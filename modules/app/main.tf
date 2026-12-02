terraform {
  required_providers {
    docker = {
      source = "kreuzwerker/docker"
    }
  }
}

variable "env" {
  type = string
}

variable "port" {
  type = number
}

resource "docker_image" "nginx" {
  name = "nginx:latest"
}

resource "docker_container" "app" {
  name  = "app-${var.env}"
  image = docker_image.nginx.image_id

  ports {
    internal = 80
    external = var.port
  }
}
