vm_image = "26.04"

ssh_public_key_path = "~/.ssh/id_ed25519.pub"

vms = {
  "cp-01" = {
    cpus   = 3
    disk   = "40G"
    memory = "3G"
  }
  "wn-01" = {
    cpus   = 7
    disk   = "80G"
    memory = "8G"
  }
}
