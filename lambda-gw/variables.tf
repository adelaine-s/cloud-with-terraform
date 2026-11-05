variable "region" {
  type    = string
  default = "ca-central-1"
}

variable "function_name" {
  type    = string
  default = "hello-api"
}

variable "stage" {
  type    = string
  default = "dev"
}

variable "log_retention_days" {
  type    = number
  default = 14
}
