variable "project_id" {
  type        = string
  description = "The target GCP Project ID"
}

variable "gcp_region" {
  type        = string
  description = "GCP Region for the resources"
}

variable "resource_name" {
  type        = string
  description = "Suffix name for the resources"
}
