output "policy_id" {
  description = "The ID of the created SCP policy"
  value       = aws_organizations_policy.workload.id
}

output "policy_arn" {
  description = "The ARN of the created SCP policy"
  value       = aws_organizations_policy.workload.arn
}

output "attachment_id" {
  description = "The ID of the policy attachment"
  value       = aws_organizations_policy_attachment.workload_attachment.id
}
