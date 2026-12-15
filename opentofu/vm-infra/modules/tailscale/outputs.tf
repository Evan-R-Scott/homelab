output "tailscale_ip" {
  value = data.tailscale_device.this.addresses
}