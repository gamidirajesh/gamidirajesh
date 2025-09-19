variable "asg_name" { type = string }
variable "load_balancer_url" { type = string }
variable "private_subnet_ids" { type = list(string) }
variable "instance_profile" { type = string }
variable "sg_id" { type = string }
variable "log_group" { type = string }
variable "instance_type" { type = string }
