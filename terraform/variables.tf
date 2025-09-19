variable "asg_name" {
  description = "Autoscaling group name"
  type        = string
}

variable "load_balancer_url" {
  description = "Load balancer URL"
  type        = string
}

variable "asg_replace_interval_days" {
  description = "Days between ASG refresh"
  type        = number
  default     = 30
}

variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

# Optional: If you want to provide your own subnets
variable "private_subnet_id" {
  description = "Private subnet IDs (leave empty for auto-discovery)"
  type        = list(string)
  default     = []
}

# Optional: If you want to provide an existing VPC
variable "vpc_id" {
  description = "VPC ID"
  type        = string
  default     = "example"
}

variable "instance_type" {
  type    = string
  default = "t3.micro"
}
