variable "project" {
  default = "QBE"
}

variable "environment" {
  default = "dev"
}

variable "frontend_sg" {
  default = "frontend"
}

variable "frontend_sg_description" {
  default = "frontend securtity group"
}

variable "bastion_sg" {
  default = "bastion"
}

variable "bastion_sg_description" {
  default = "bastion securtity group"
}

variable "mongodb_ports_vpn" {
  default = [22, 27017]
}

variable "redis_ports_vpn" {
  default = [22, 6379]
}

variable "mysql_ports_vpn" {
  default = [22, 3306]
}

variable "rabitmq_ports_vpn" {
  default = [22, 5672]
}



