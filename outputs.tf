
output "vm_name" {
  value = openstack_compute_instance_v2.vm.name
}

output "vm_ip" {
  value = openstack_compute_instance_v2.vm.access_ip_v4
}

output "ssh_command" {
  value = "ssh -i ~/.ssh/tf_openstack ubuntu@${openstack_compute_instance_v2.vm.access_ip_v4}"
}
