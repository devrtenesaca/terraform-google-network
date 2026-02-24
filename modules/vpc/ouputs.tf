output "vpc_name" {
  description = "returns the name of vpc"
  value       = google_compute_network.this_vpc.name
}

