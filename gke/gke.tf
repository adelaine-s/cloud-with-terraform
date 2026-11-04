# Equivalent of:
# gcloud container clusters create ${CLUSTER_NAME} \
#   --zone ${GCP_ZONE} \
#   --network ${CLUSTER_NAME} \
#   --subnetwork subnet-1 \
#   --machine-type e2-standard-2 \
#   --num-nodes 2 \
#   --gateway-api=standard \
#   --workload-pool=${GCP_PROJECT_ID}.svc.id.goog

resource "google_container_cluster" "primary" {
  name     = var.cluster_name
  location = var.zone

  network    = google_compute_network.vpc.id
  subnetwork = google_compute_subnetwork.subnet.id

  # We manage the node pool separately below, so remove the default one.
  remove_default_node_pool = true
  initial_node_count       = 1

  workload_identity_config {
    workload_pool = "${var.project_id}.svc.id.goog"
  }

  gateway_api_config {
    channel = "CHANNEL_STANDARD"
  }

  deletion_protection = false

  depends_on = [google_project_service.apis]
}

resource "google_container_node_pool" "primary_nodes" {
  name     = "${var.cluster_name}-node-pool"
  location = var.zone
  cluster  = google_container_cluster.primary.name

  node_count = var.node_count

  node_config {
    machine_type = var.machine_type

    oauth_scopes = [
      "https://www.googleapis.com/auth/cloud-platform",
    ]
  }
}
