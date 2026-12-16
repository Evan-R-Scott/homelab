resource "local_file" "cloud_init" {
  filename = "${path.module}/.generated/${var.vm_name}-cloud-init.yaml"
  content = templatefile("${path.module}/cloud-init.tftpl", {
    ssh_public_key = trimspace(var.ssh_public_key)
  })
}

resource "multipass_instance" "this" {
  name                = var.vm_name
  image               = var.vm_image
  cloud_init_file     = local_file.cloud_init.filename
  cpus                = var.vm_cpus
  disk                = var.vm_disk
  memory              = var.vm_memory
  wait_for_cloud_init = true
}