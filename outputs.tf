output "instance_ip" {
  value       = google_compute_instance.private_vm.network_interface[0].network_ip
  description = "The private IP address of the instance"
}
