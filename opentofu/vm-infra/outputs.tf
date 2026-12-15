output "vm_name" {
  value = module.vm_multipass.vm_name
}

output "tailscale_ip" {
  value = module.vm_tailscale.tailscale_ip
}