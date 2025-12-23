
variable "auth_url" {}
variable "project_name" {}
variable "username" {}
variable "password" {}

variable "region" {
  default = "RegionOne"
}

variable "public_network_name" {
  default = "public1"
}

variable "image_name" {
  default = "ubuntu-22.04"
}

variable "flavor_name" {
  default = "m1.small"
}

variable "ssh_key_name" {
  default = "tf-local-key"
}

variable "ssh_public_key_path" {
  description = "Chemin vers la clé publique SSH locale"
  default     = "~/.ssh/tf_openstack.pub"
}

variable "allowed_ssh_cidr" {
  default = "0.0.0.0/0"
}
