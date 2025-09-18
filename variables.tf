variable "vpc_info" {
  type = object({
    vpc_cidr = string
  })
  description = "VPC configuration"
}

variable "subnets" {
  type = map(object({
    cidr_block = string
    az         = string
  }))
  description = "Map of subnets to create"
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

variable "env" {
  type        = string
  description = "Environment (dev, staging, prod)"
}

variable "ami_id" {
  type        = string
  description = "AMI ID for EC2 instance"
  default     = "ami-0aff18ec83b712f05" # Ubuntu 22.04 LTS (us-west-2)
}

variable "key_name" {
  type        = string
  description = "AWS Key Pair name"
  default     = "tc"
}
