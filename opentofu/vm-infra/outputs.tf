output "tailscale_ips" {
  description = "Tailscale addresses, keyed by VM name"
  value       = { for name, m in module.vm_tailscale : name => m.tailscale_ip }
}
