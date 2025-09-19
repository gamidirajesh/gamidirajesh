## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_aws"></a> [aws](#requirement\_aws) | ~> 6.14.0 |

## Providers

No providers.

## Modules

| Name | Source | Version |
|------|--------|---------|
| <a name="module_asg"></a> [asg](#module\_asg) | ./modules/asg | n/a |
| <a name="module_iam"></a> [iam](#module\_iam) | ./modules/iam | n/a |
| <a name="module_logging"></a> [logging](#module\_logging) | ./modules/logging | n/a |
| <a name="module_refresh"></a> [refresh](#module\_refresh) | ./modules/refresh | n/a |
| <a name="module_vpc"></a> [vpc](#module\_vpc) | ./modules/vpc | n/a |

## Resources

No resources.

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_asg_name"></a> [asg\_name](#input\_asg\_name) | Autoscaling group name | `string` | n/a | yes |
| <a name="input_asg_replace_interval_days"></a> [asg\_replace\_interval\_days](#input\_asg\_replace\_interval\_days) | Days between ASG refresh | `number` | `30` | no |
| <a name="input_aws_region"></a> [aws\_region](#input\_aws\_region) | AWS region | `string` | `"us-east-1"` | no |
| <a name="input_instance_type"></a> [instance\_type](#input\_instance\_type) | n/a | `string` | `"t3.micro"` | no |
| <a name="input_load_balancer_url"></a> [load\_balancer\_url](#input\_load\_balancer\_url) | Load balancer URL | `string` | n/a | yes |
| <a name="input_private_subnet_id"></a> [private\_subnet\_id](#input\_private\_subnet\_id) | Private subnet IDs (leave empty for auto-discovery) | `list(string)` | `[]` | no |
| <a name="input_vpc_id"></a> [vpc\_id](#input\_vpc\_id) | VPC ID | `string` | `"example"` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_asg_log_group"></a> [asg\_log\_group](#output\_asg\_log\_group) | n/a |
| <a name="output_asg_name"></a> [asg\_name](#output\_asg\_name) | n/a |
| <a name="output_asg_private_subnets"></a> [asg\_private\_subnets](#output\_asg\_private\_subnets) | n/a |
| <a name="output_asg_sg_id"></a> [asg\_sg\_id](#output\_asg\_sg\_id) | n/a |
| <a name="output_refresh_lambda"></a> [refresh\_lambda](#output\_refresh\_lambda) | n/a |
