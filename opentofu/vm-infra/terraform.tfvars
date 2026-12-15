vm_image = "24.04"

ssh_public_key_path = "~/.ssh/id_ed25519.pub"

vms = {
  "cp-01" = {
    cpus   = 1
    disk   = "5GiB"
    memory = "1GiB"
  }
  "wn-01" = {
    cpus   = 1
    disk   = "5GiB"
    memory = "1GiB"
  }
}
