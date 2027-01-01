variable "region" {
  description = "The AWS region where the VPC will be created."
  type        = string
}

variable "vpc_name" {
    description = "The name of the VPC."
    type        = string
}

variable "vpc_cidr" {
    description = "The CIDR block for the VPC."
    type        = string

    validation {
        condition = can(cidrhost(var.vpc_cidr, 0))
        error_message = "The CIDR block must be a valid CIDR notation."
    }
}

variable "subnet_prefix_length" {
    description = "The prefix length for the subnets."
    type        = number

    validation {
        condition = (
            var.subnet_prefix_length >= 1 && 
            var.subnet_prefix_length <= 32
            floor(var.subnet_prefix_length) == var.subnet_prefix_length
        )
        error_message = "The subnet prefix number must be an integer between 1 and 32."
    }
}

variable "subnet_count" {
    description = "Number of subnets to create"
    type        = number

    validation {
        condition = (
            var.subnet_count => 1 && floor(var.subnet_count) == var.subnet_count
        )
        error_message = "subnet_count must be a possitive whole number"
    }
}

variable "public_subnet_offset" {
    description = "subnet index at which public subnet allocation starts"
    type = number
}
