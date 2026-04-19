variable "az-rg-name" {
  default = "storage-account"
  type    = string
}

variable "tag-value" {
  type        = map(string)
  description = "Tag values for the resource tags"
  default = {
    "environment" = "staging"
    "managed_by"  = "terraform"
    "deployment"  = "testing"
  }
}

# using the count method and as list variable for creating multiple storage accounts based on the length of the storage_acc_name variable. The name of each storage account is determined by the value at the corresponding index in the storage_acc_name list. The resource group name and location are derived from the azurerm_resource_group.az-rg resource. The account tier and replication type are set to the first values in their respective lists. Tags are applied to each storage account using values from the tag-value map variable.

# variable "storage_acc_name" {
#   type        = list(string)
#   description = "No of storage accounts will be created"
#   default = [ "testing2823727","abdj288883" ]
# }

# using for each as set or map for creating multiple storage accounts based on the length of the for_each_value variable. The name of each storage account is determined by the value at the corresponding index in the storage_acc_name list. The resource group name and location are derived from the azurerm_resource_group.az-rg resource. The account tier and replication type are set to the first values in their respective lists. Tags are applied to each storage account using values from the tag-value map variable.
variable "storage_acc_name" {
  type        = set(string)
  description = "No of storage accounts will be created"
  default     = ["testing2823727", "abdj288883"]
}

variable "for_each_value" {
  type        = list(number)
  default     = [1, 2, 3]
  description = "List of numbers to create multiple storage accounts using for_each"
}


variable "allowed_locations" {
  default     = ["West Europe", "North Europe"]
  type        = list(string)
  description = "Allowed locations for the resources"
}

variable "replication_type" {
  default     = ["LRS", "GRS", "ZRS"]
  type        = list(string)
  description = "Allowed replication types for the storage account"
}

variable "account_tier" {
  default     = ["Standard", "Premium"]
  type        = list(string)
  description = "Allowed account tiers for the storage account"
}