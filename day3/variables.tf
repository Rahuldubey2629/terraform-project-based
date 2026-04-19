variable "prefix" {
  default = "tfvmex"
  type    = string
}

variable "is_delete_os_disk_on_termination" {
  description = "Whether to delete the OS disk when deleting the VM"
  type        = bool
  default     = true
}

variable "env-value" {
  type        = string
  description = "Env value for the resource tags"
  default     = "staging"
}

variable "network_address_space" {
  default     = ["10.0.0.0/16"]
  description = "Network adress space"
  type        = list(string)
}

variable "network_adress_space_subnet" {
  default     = ["10.0.2.0/24"]
  description = "Subnet address space"
  type        = list(string)
}

variable "vm_size" {
  default     = "Standard_DS1_v2"
  type        = string
  description = "The size of the virtual machine"
}