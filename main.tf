terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "3.6.2"
    }
  }
}

provider "docker" {
  # No config needed for Docker Desktop
}

# Pull Ubuntu image
resource "docker_image" "ubuntu" {
  name = "ubuntu:20.04"
}

# Create container from the image
resource "docker_container" "ubuntu" {
  name  = "my-ubuntu-container"
  image = docker_image.ubuntu.image_id
  command = ["sleep", "3600"]
}
