# Multipass

variable "vms" {
  description = "VMs to create, keyed by name"
  type = map(object({
    cpus   = number
    disk   = string
    memory = string
  }))
}

variable "vm_image" {
  description = "OS image to launch"
  type        = string
}

variable "ssh_public_key_path" {
  description = "Path to public SSH key"
  type        = string
}
