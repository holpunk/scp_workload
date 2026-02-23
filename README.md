# SCP Workload Security Baseline

This directory contains Terraform code to create and deploy an AWS Organizations Service Control Policy (SCP) tailored for a **Workload Account**. 

## What This Policy Does

This baseline SCP includes the following preventative security guardrails:
1. **Deny Root Account Access**: Prevents the root user from performing any actions.
2. **Deny Leaving the Organization**: Prevents member accounts from calling `organizations:LeaveOrganization`.
3. **Deny Disabling CloudTrail**: Prevents users from stopping or deleting foundational CloudTrails.
4. **Deny Disabling Security Services**: Prevents users from disabling GuardDuty, Security Hub, and Macie.
5. **Deny Deleting VPC Flow Logs**: Prevents the deletion of VPC flow logs.

## Usage

1. Initialize Terraform:
   ```bash
   terraform init
   ```

2. Review the resources to be created:
   ```bash
   terraform plan -var="target_id=YOUR_ACCOUNT_OR_OU_ID"
   ```

3. Apply the changes:
   ```bash
   terraform apply -var="target_id=YOUR_ACCOUNT_OR_OU_ID"
   ```

## Variables

- `aws_region`: The AWS region to operate in (default: `us-east-1`).
- `target_id`: The ID of the AWS Organization root, OU, or account to attach the SCP to (e.g., `ou-xxxx-yyyyyyy` or `123456789012`).

**Note:** Ensure that SCPs are enabled at your AWS Organization's root level before attaching this policy.
