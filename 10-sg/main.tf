module "frontend" {
  source = "git::https://github.com/dopathi0077/terraform-aws-security-group.git?ref=main"
  project = var.project
  environment = var.environment
  sg_name = var.frontend_sg
  sg_descrption = var.frontend_sg_description
  vpc_id = local.vpc_id
  }

module "bastion" {
  source = "git::https://github.com/dopathi0077/terraform-aws-security-group.git?ref=main"
  project = var.project
  environment = var.environment
  sg_name = var.bastion_sg
  sg_descrption = var.bastion_sg_description
  vpc_id = local.vpc_id
  }
# this is to accept connection to bastion instance
resource "aws_security_group_rule" "bastion_sg_rule" {
    type   = "ingress" 
    from_port        = 22
    to_port          = 22
    protocol         = "tcp"
    cidr_blocks      = ["0.0.0.0/0"]
    security_group_id = module.bastion.sg_id
}

module "backend_alb" {
  source = "git::https://github.com/dopathi0077/terraform-aws-security-group.git?ref=main"
  project = var.project
  environment = var.environment
  sg_name = "backend_alb"
  sg_descrption = "for backend alb"
  vpc_id = local.vpc_id
  }

module "vpn" {
  source = "git::https://github.com/dopathi0077/terraform-aws-security-group.git?ref=main"
  project = var.project
  environment = var.environment
  sg_name = "vpn"
  sg_descrption = "vpn"
  vpc_id = local.vpc_id
  }

module "mongodb" {
  source = "git::https://github.com/dopathi0077/terraform-aws-security-group.git?ref=main"
  project = var.project
  environment = var.environment
  sg_name = "mongodb"
  sg_descrption = "mongodb"
  vpc_id = local.vpc_id
  }

module "mysql" {
  source = "git::https://github.com/dopathi0077/terraform-aws-security-group.git?ref=main"
  project = var.project
  environment = var.environment
  sg_name = "mysql"
  sg_descrption = "mysql"
  vpc_id = local.vpc_id
  }

module "redis" {
  source = "git::https://github.com/dopathi0077/terraform-aws-security-group.git?ref=main"
  project = var.project
  environment = var.environment
  sg_name = "redis"
  sg_descrption = "redis"
  vpc_id = local.vpc_id
  }

module "rabbitmq" {
  source = "git::https://github.com/dopathi0077/terraform-aws-security-group.git?ref=main"
  project = var.project
  environment = var.environment
  sg_name = "rabbitmq"
  sg_descrption = "rabbitmq"
  vpc_id = local.vpc_id
  }
# connection to ALB from bastion host  host on port 80
resource "aws_security_group_rule" "backend_alb_bastion" {
    type   = "ingress" 
    from_port        = 80
    to_port          = 80
    protocol         = "tcp"
    source_security_group_id = module.bastion.sg_id
    security_group_id = module.backend_alb.sg_id
}

resource "aws_security_group_rule" "vpn_ssh" {
    type   = "ingress" 
    from_port        = 22
    to_port          = 22
    protocol         = "tcp"
    cidr_blocks      = ["0.0.0.0/0"]
    security_group_id = module.vpn.sg_id
}

resource "aws_security_group_rule" "vpn_https" {
    type   = "ingress" 
    from_port        = 443
    to_port          = 443
    protocol         = "tcp"
    cidr_blocks      = ["0.0.0.0/0"]
    security_group_id = module.vpn.sg_id
}

resource "aws_security_group_rule" "vpn_1194" {
    type   = "ingress" 
    from_port        = 1194
    to_port          = 1194
    protocol         = "tcp"
    cidr_blocks      = ["0.0.0.0/0"]
    security_group_id = module.vpn.sg_id
}

resource "aws_security_group_rule" "vpn_943" {
    type   = "ingress" 
    from_port        = 943
    to_port          = 943
    protocol         = "tcp"
    cidr_blocks      = ["0.0.0.0/0"]
    security_group_id = module.vpn.sg_id
}

#Backend ALB
resource "aws_security_group_rule" "backend_alb_vpn" {
  type              = "ingress"
  from_port         = 80
  to_port           = 80
  protocol          = "tcp"
  source_security_group_id = module.vpn.sg_id
  security_group_id = module.backend_alb.sg_id
}

#mongodb connection from vpn
resource "aws_security_group_rule" "mongodb_vpn" {
  count = length(var.mongodb_ports_vpn)
  type              = "ingress"
  from_port         = var.mongodb_ports_vpn[count.index]
  to_port           = var.mongodb_ports_vpn[count.index]
  protocol          = "tcp"
  source_security_group_id = module.vpn.sg_id
  security_group_id = module.mongodb.sg_id
}

#mongodb connection from vpn
resource "aws_security_group_rule" "redis_vpn_ssh" {
  count = length(var.redis_ports_vpn)
  type              = "ingress"
  from_port         = var.redis_ports_vpn[count.index]
  to_port           = var.redis_ports_vpn[count.index]
  protocol          = "tcp"
  source_security_group_id = module.vpn.sg_id
  security_group_id = module.redis.sg_id
}

resource "aws_security_group_rule" "mysql_vpn_ssh" {
  count = length(var.mysql_ports_vpn)
  type              = "ingress"
  from_port         = var.mysql_ports_vpn[count.index]
  to_port           = var.mysql_ports_vpn[count.index]
  protocol          = "tcp"
  source_security_group_id = module.vpn.sg_id
  security_group_id = module.mysql.sg_id
}

resource "aws_security_group_rule" "rabbitmq_vpn_ssh" {
  count = length(var.rabitmq_ports_vpn)
  type              = "ingress"
  from_port         = var.rabitmq_ports_vpn[count.index]
  to_port           = var.rabitmq_ports_vpn[count.index]
  protocol          = "tcp"
  source_security_group_id = module.vpn.sg_id
  security_group_id = module.rabbitmq.sg_id
}



