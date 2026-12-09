variable "ec2_secondary_networks" {
  description = <<EOT
Map of ec2_secondary_networks, attributes below
Required:
    - ipv4_cidr_block
    - network_type
Optional:
    - region
    - tags
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - update (optional)
EOT

  type = map(object({
    ipv4_cidr_block = string
    network_type    = string
    region          = optional(string)
    tags            = optional(map(string))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      update = optional(string)
    }))
  }))
}

