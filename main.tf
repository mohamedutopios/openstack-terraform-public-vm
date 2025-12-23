
terraform {
  required_providers {
    openstack = {
      source  = "terraform-provider-openstack/openstack"
      version = "~> 1.54"
    }
  }
}

provider "openstack" {
  auth_url    = var.auth_url
  tenant_name = var.project_name
  user_name   = var.username
  password    = var.password
  region      = var.region
}

data "openstack_networking_network_v2" "public_net" {
  name = var.public_network_name
}

resource "openstack_compute_keypair_v2" "local_key" {
  name       = var.ssh_key_name
  public_key = file(var.ssh_public_key_path)
}

resource "openstack_networking_secgroup_v2" "vm_secgroup" {
  name        = "tf-public-vm-secgroup"
  description = "Autorise SSH et ICMP"
}

resource "openstack_networking_secgroup_rule_v2" "ssh" {
  direction         = "ingress"
  ethertype         = "IPv4"
  protocol          = "tcp"
  port_range_min    = 22
  port_range_max    = 22
  remote_ip_prefix  = var.allowed_ssh_cidr
  security_group_id = openstack_networking_secgroup_v2.vm_secgroup.id
}

resource "openstack_networking_secgroup_rule_v2" "icmp" {
  direction         = "ingress"
  ethertype         = "IPv4"
  protocol          = "icmp"
  remote_ip_prefix  = "0.0.0.0/0"
  security_group_id = openstack_networking_secgroup_v2.vm_secgroup.id
}

resource "openstack_compute_instance_v2" "vm" {
  name          = "tf-public-vm-01"
  image_name   = var.image_name
  flavor_name  = var.flavor_name
  key_pair     = openstack_compute_keypair_v2.local_key.name

  security_groups = [
    openstack_networking_secgroup_v2.vm_secgroup.name
  ]

  network {
    uuid = data.openstack_networking_network_v2.public_net.id
  }
}
