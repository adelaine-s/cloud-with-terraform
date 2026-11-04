# Equivalent of: gcloud compute networks create ${CLUSTER_NAME} --subnet-mode=custom
resource "google_compute_network" "vpc" {
  name                    = var.cluster_name
  auto_create_subnetworks = false

  depends_on = [google_project_service.apis]
}

# Equivalent of: gcloud compute networks subnets create subnet-1 ...
resource "google_compute_subnetwork" "subnet" {
  name          = "subnet-1"
  network       = google_compute_network.vpc.id
  region        = var.region
  ip_cidr_range = var.subnet_cidr

  # Optional but recommended for GKE: secondary ranges for pods/services
  # if you want VPC-native (alias IP) clusters, e.g.:
  # secondary_ip_range {
  #   range_name    = "pods"
  #   ip_cidr_range = "10.4.0.0/14"
  # }
  # secondary_ip_range {
  #   range_name    = "services"
  #   ip_cidr_range = "10.8.0.0/20"
  # }
}
