terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 4.2"
    }
  }
}

provider "docker" {}

resource "docker_network" "secure_net" {
  name = "secure-web-net"
}

resource "docker_image" "flask_app" {
  name         = "secure-flask-app:latest"
  keep_locally = true
  build {
    context = "${path.module}/app"
  }
}

resource "docker_image" "nginx" {
  name         = "nginx:alpine"
  keep_locally = false
}

resource "docker_container" "flask_app" {
  name  = "flask-app"
  image = docker_image.flask_app.image_id

  networks_advanced {
    name = docker_network.secure_net.name
  }
}

resource "docker_container" "nginx" {
  name  = "nginx-proxy"
  image = docker_image.nginx.image_id

  networks_advanced {
    name = docker_network.secure_net.name
  }

  volumes {
    host_path      = abspath("${path.module}/nginx/default.conf")
    container_path = "/etc/nginx/conf.d/default.conf"
    read_only      = true
  }

  ports {
    internal = 80
    external = 8080
    ip       = "127.0.0.1"
  }

  depends_on = [docker_container.flask_app]
}
