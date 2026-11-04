How to use terraform with GCP

https://www.youtube.com/watch?v=VCayKl82Lt8&t=221s

Must create a service account to allow terraform access to ur gcp account

- its available in IAM and admin service
- for admin permission: basic -> owner
- you need an api key for this service key acc

Note:
`variables.tf` and `terraform.tfvars`

- DO NOT commit .tfvars

```tf
//variables.tf
variable "project_id" {
    description = "GCP project ID"
    type        = string
}

variable "cluster_name" {
    description = "GKE cluster name"
    type        = string
}

//terraform.tfvars
project_id   = "kubernetes-cluster-test"
cluster_name = "my-gke-cluster"

//resource
resource "google_container_cluster" "primary" {
  name     = var.cluster_name
  project  = var.project_id
  location = "us-central1"
}
```

In this folder is a very basic GKE cluster
