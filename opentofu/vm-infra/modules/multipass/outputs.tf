output "vm_name" {
  value = multipass_instance.this.name
}

output "vm_local_ip" {
  value = multipass_instance.this.ipv4[0]
}