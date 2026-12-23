terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {}

resource "docker_image" "notes_app" {
  name         = "sivaram2007/notes-app:latest"
  keep_locally = false
}

resource "docker_container" "notes_container" {
  name  = "notes-api-tf"
  image = docker_image.notes_app.image_id
  ports {
    internal = 5000
    external = 5001
  }
}
