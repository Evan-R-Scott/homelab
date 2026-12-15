module "vm_multipass" {
  source         = "./modules/multipass"
  vm_name        = var.vm_name
  vm_image       = var.vm_image
  vm_cpus        = var.vm_cpus
  vm_disk        = var.vm_disk
  vm_memory      = var.vm_memory
  ssh_public_key = file(pathexpand(var.ssh_public_key_path))
}


module "vm_tailscale" {
  source      = "./modules/tailscale"
  vm_name     = module.vm_multipass.vm_name
  vm_local_ip = module.vm_multipass.vm_local_ip
}