variable "region" {
  type    = string
  default = "us-east-1"
}

variable "name" {
  type    = string
  default = "simple-web"
}

variable "instance_type" {
  type    = string
  default = "t3.micro"
}

variable "min_size" {
  type    = number
  default = 2
}

variable "max_size" {
  type    = number
  default = 4
}

variable "desired_capacity" {
  type    = number
  default = 2
}

variable "cpu_target" {
  description = "Target average CPU % for scaling"
  type        = number
  default     = 50
}
