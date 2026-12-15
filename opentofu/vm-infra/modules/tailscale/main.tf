resource "tailscale_tailnet_key" "this" {
  reusable      = true
  preauthorized = true
  expiry        = 3600
  description   = "Auth key for ${var.vm_name}"
}

resource "terraform_data" "install_tailscale" {
  triggers_replace = [var.vm_local_ip]
  input            = var.vm_name

  # Remove the node from the tailnet when the VM is destroyed.
  provisioner "local-exec" {
    when    = destroy
    command = "multipass exec ${self.input} -- sudo tailscale logout || true"
  }

  provisioner "local-exec" {
    command = "multipass exec ${var.vm_name} -- bash -c 'curl -fsSL https://tailscale.com/install.sh | sh && sudo tailscale up --auth-key=${tailscale_tailnet_key.this.key} --hostname=${var.vm_name}'"
  }
}

data "tailscale_device" "this" {
  hostname   = var.vm_name
  wait_for   = "60s"
  depends_on = [terraform_data.install_tailscale]
}

resource "tailscale_device_key" "this" {
  device_id           = data.tailscale_device.this.node_id
  key_expiry_disabled = true
}