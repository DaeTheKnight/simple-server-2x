variable "project_id" {
type = string
description = "ID of the Google Project"
}
variable "region" {
type = string
description = "Default Region"
default = "africa-south1"
}
variable "zone" {
type = string
description = "Default Zone"
default = "africa-south1-a"
}
variable "server_name" {
type = string
description = "Name of server"
}
variable "machine_type" {
type = string
description = "Machine Type"
default = "e2-medium"
}
variable "network" {
  description = "Name of the VPC network"
  type        = string
}
variable "firewall_name" {
  type        = string
  description = "Name of the firewall rule"
}
variable "subnets" {
  description = "Map of subnet configurations"
  type = map(object({
    region         = string
    ip_cidr_range  = string
  }))
}
