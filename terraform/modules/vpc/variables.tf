variable "asg_name" {
  type    = string
  default = "asg"
}

variable "vpc_id" {
  description = "VPC ID to deploy into (default: default VPC)"
  type        = string
  default     = ""
}

variable "private_subnet_id" {
  description = "Private subnet to use."
  type        = list(string)
  default     = []
}

