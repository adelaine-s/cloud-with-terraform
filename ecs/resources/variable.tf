variable "region" {
  default = "us-east-1"
}

variable "app_name" {
  default = "demo-app"
}

variable "image" {
  default = "busybox:latest"
}

variable "command" {
  type    = list(string)
  default = ["sh", "-c", "while true; do echo 'hello from ECS'; sleep 30; done"]
}