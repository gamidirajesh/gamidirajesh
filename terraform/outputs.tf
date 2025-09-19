output "asg_name" {
  value = module.asg.asg_name
}

output "asg_log_group" {
  value = module.logging.log_group
}

output "asg_sg_id" {
  value = module.vpc.sg_id
}

output "asg_private_subnets" {
  value = module.vpc.private_subnet_id
}

output "refresh_lambda" {
  value = module.refresh.refresh_lambda
}
