locals {
    # Take the prefix length from the CIDR block
    vpc_prefix_length = tonumber(split("/", var.vpc_cidr)[1])

    subnet_newbits = var.subnet_prefix_length - local.vpc_prefix_length

}