output "iam_user_system_admin_name" {
  value = aws_iam_user.system-admin-user1.name
}

output "iam_group_system_admin_name" {
  value = aws_iam_group.system-admin-group.name
}

// Start IAM Policy Outputs
output "iam_policy_id" {
  value = aws_iam_policy.TEDEM-RO-Policy.id
}

output "iam_policy_arn" {
  value = aws_iam_policy.TEDEM-RO-Policy.arn
}

// End IAM Policy Outputs

output "aws_iam_group_policy_attachment" {
  value = aws_iam_group_policy_attachment.allow-everything-not-iam-attachment.id
}
