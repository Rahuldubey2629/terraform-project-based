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

variable "count_value" {
  default     = 1
  type        = number
  description = "No of storage accounts will be created"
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