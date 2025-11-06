variable "project_id" {
  description = "The Google Cloud project ID"
  type        = string
}

variable "project" {
  description = "Project name"
  type        = string
}

variable "env" {
  description = "Environment name"
  type        = string
}

variable "region" {
  description = "The region for resources"
  type        = string
}

variable "network" {
  description = "The VPC network self link"
  type        = string
}