variable "project_id" {
  description = "GCP project ID"
  type        = string
  default     = "kubernetes-cluster-test"
}

variable "gcp_svc_key" {
  type = string 
  default = "<key path>"
}

variable "region" {
  description = "GCP region"
  type        = string
  default     = "us-central1"
}

variable "zone" {
  description = "GCP zone"
  type        = string
  default     = "us-central1-a"
}

variable "cluster_name" {
  description = "Name used for the network, subnetwork prefix, and GKE cluster"
  type        = string
  default     = "my-gke-cluster"
}

variable "subnet_cidr" {
  description = "CIDR range for the GKE subnet"
  type        = string
  default     = "10.0.0.0/20"
}

variable "machine_type" {
  description = "Machine type for GKE nodes"
  type        = string
  default     = "e2-standard-2"
}

variable "node_count" {
  description = "Number of nodes in the default node pool"
  type        = number
  default     = 2
}
