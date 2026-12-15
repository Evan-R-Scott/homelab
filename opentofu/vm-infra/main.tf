module "vm_multipass" {
  for_each = var.vms
  source   = "./modules/multipass"

  vm_name        = each.key
  vm_image       = var.vm_image
  vm_cpus        = each.value.cpus
  vm_disk        = each.value.disk
  vm_memory      = each.value.memory
  ssh_public_key = file(pathexpand(var.ssh_public_key_path))
}

module "vm_tailscale" {
  for_each = var.vms
  source   = "./modules/tailscale"

  vm_name     = module.vm_multipass[each.key].vm_name
  vm_local_ip = module.vm_multipass[each.key].vm_local_ip
}
