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
