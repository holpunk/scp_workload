data "aws_iam_policy_document" "workload_scp" {
  # Deny root user access
  statement {
    sid       = "DenyRootAccountAccess"
    effect    = "Deny"
    actions   = ["*"]
    resources = ["*"]
    condition {
      test     = "StringLike"
      variable = "aws:PrincipalArn"
      values   = ["arn:aws:iam::*:root"]
    }
  }

  # Prevent leaving organization
  statement {
    sid       = "DenyLeavingOrganization"
    effect    = "Deny"
    actions   = ["organizations:LeaveOrganization"]
    resources = ["*"]
  }

  # Prevent disabling CloudTrail
  statement {
    sid    = "DenyDisablingCloudTrail"
    effect = "Deny"
    actions = [
      "cloudtrail:StopLogging",
      "cloudtrail:DeleteTrail",
      "cloudtrail:UpdateTrail"
    ]
    resources = ["*"]
  }

  # Prevent disabling fundamental security services
  statement {
    sid    = "DenyDisablingSecurityServices"
    effect = "Deny"
    actions = [
      "guardduty:DeleteDetector",
      "guardduty:DisableOrganizationAdminAccount",
      "securityhub:DisableSecurityHub",
      "macie2:DisableMacie"
    ]
    resources = ["*"]
  }

  # Prevent deleting VPC flow logs
  statement {
    sid       = "DenyDeletingVPCFlowLogs"
    effect    = "Deny"
    actions   = ["ec2:DeleteFlowLogs"]
    resources = ["*"]
  }
}

resource "aws_organizations_policy" "workload" {
  name        = "workload-account-security-scp"
  description = "Security baseline SCP for workload accounts"
  type        = "SERVICE_CONTROL_POLICY"
  content     = data.aws_iam_policy_document.workload_scp.json
}

resource "aws_organizations_policy_attachment" "workload_attachment" {
  policy_id = aws_organizations_policy.workload.id
  target_id = var.target_id
}
