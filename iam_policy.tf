
#1. Create an IAM Policy for TEDEM ReadOnly access
resource "aws_iam_policy" "TEDEM-RO-Policy" {
  name       = "TEDEM-RO"
  path        = "/"
  description = "ReadOnly access to selected services in TEDEM"
  policy = file("policy/TEDEM-ReadOnly.json")
}

#2. Attach the IAM Policy to the IAM Group
resource "aws_iam_group_policy_attachment" "allow-everything-not-iam-attachment" {
  group      = aws_iam_group.system-admin-group.name
  policy_arn = aws_iam_policy.TEDEM-RO-Policy.arn
}

