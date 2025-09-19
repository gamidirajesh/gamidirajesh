terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.14.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}
# ───────────────────────────────
# VPC & Networking
# ───────────────────────────────
module "vpc" {
  source            = "./modules/vpc"
  asg_name          = var.asg_name
  vpc_id            = var.vpc_id
  private_subnet_id = var.private_subnet_id
}

# # ───────────────────────────────
# # IAM Role / Instance Profile
# # ───────────────────────────────
module "iam" {
  source   = "./modules/iam"
  asg_name = var.asg_name
}

# # ───────────────────────────────
# # Logging (CloudWatch Log Group)
# # ───────────────────────────────
module "logging" {
  source   = "./modules/logging"
  asg_name = var.asg_name
}

# # ───────────────────────────────
# # AutoScaling Group + Launch Template
# # ───────────────────────────────
module "asg" {
  source             = "./modules/asg"
  asg_name           = var.asg_name
  load_balancer_url  = var.load_balancer_url
  private_subnet_ids = module.vpc.private_subnet_id
  instance_profile   = module.iam.instance_profile
  instance_type      = var.instance_type
  sg_id              = module.vpc.sg_id
  log_group          = module.logging.log_group
}

# # ───────────────────────────────
# # Lambda + EventBridge for Refresh
# # ───────────────────────────────
module "refresh" {
  source   = "./modules/refresh"
  asg_name = module.asg.asg_name
  interval = var.asg_replace_interval_days
}
