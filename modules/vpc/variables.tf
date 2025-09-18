variable "vpc_cidr" {
  type        = string
  description = "CIDR block for VPC"
}

variable "subnets" {
  type = map(object({
    cidr_block = string
    az         = string
  }))
  description = "Map of subnets to create"
}

variable "common_tags" {
  type        = map(string)
  description = "Common tags to be applied to all resources"
  default     = {}
}
