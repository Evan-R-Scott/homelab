# Multipass

variable "vm_name" {
  description = "Name for the instance"
  type        = string
}

variable "vm_image" {
  description = "OS image to launch"
  type        = string
}

variable "vm_cpus" {
  description = "Number of CPUs to allocate"
  type        = number
}

variable "vm_disk" {
  description = "Disk space to allocate"
  type        = string
}

variable "vm_memory" {
  description = "Amount of memory to allocate"
  type        = string
}

variable "ssh_public_key_path" {
  description = "Path to public SSH key"
  type        = string
}
