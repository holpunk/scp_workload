variable "aws_region" {
  description = "The AWS region to deploy the resources in"
  type        = string
  default     = "us-east-1"
}

variable "target_id" {
  description = "The ID of the AWS account, OU, or organization root to attach the policy"
  type        = string
}
