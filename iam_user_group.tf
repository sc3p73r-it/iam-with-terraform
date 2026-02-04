# 1. Create an IAM User.
resource "aws_iam_user" "system-admin-user1" {
  name = "falcon"
}

# 2. Create an IAM Group named "system-admin-group"
resource "aws_iam_group" "system-admin-group" {
  name = "system-admin-group"
}

# 3. Add the IAM User to the IAM Group
resource "aws_iam_user_group_membership" "system-admin-user1-membership" {
  user = aws_iam_user.system-admin-user1.name
  groups = [
    aws_iam_group.system-admin-group.name
  ]
}