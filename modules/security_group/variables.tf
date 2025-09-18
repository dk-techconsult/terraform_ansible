variable "vpc_id" {
  type        = string
  description = "ID of the VPC where security group will be created"
}

variable "ingress_rules" {
  type = list(object({
    description = string
    protocol    = string
    from_port   = number
    to_port     = number
    cidr_blocks = list(string)
  }))
  description = "List of ingress rules for the security group"
}

variable "common_tags" {
  type        = map(string)
  description = "Common tags to be applied to all resources"
  default     = {}
}
