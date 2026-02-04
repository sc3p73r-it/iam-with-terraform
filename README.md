# Terraform for AWS IAM Management

This repository contains Terraform code to manage AWS Identity and Access Management (IAM) resources. It provides a basic setup for creating an IAM user, an IAM group, adding the user to the group, creating a custom IAM policy, and attaching it to the group.

## Prerequisites

Before you begin, ensure you have the following installed and configured:

*   **Terraform**: [Download and install Terraform](https://www.terraform.io/downloads.html).
*   **AWS Account**: An active AWS account.
*   **AWS CLI**: [Install and configure the AWS CLI](https://docs.aws.amazon.com/cli/latest/userguide/cli-chap-configure.html) with your credentials. The IAM user/role you use to run Terraform needs permissions to manage IAM resources.

## File Structure

```
.
├── provider.tf             # Configures the AWS provider
├── iam_user_group.tf       # Defines the IAM user and group
├── iam_policy.tf           # Defines the IAM policy and attachment
└── policy/
    └── TEDEM-ReadOnly.json # IAM policy document in JSON format
```

## Step-by-Step Guide to Create and Attach an IAM Policy

Follow these steps to deploy the IAM resources using Terraform. This guide will walk you through creating a new IAM policy from a JSON file (e.g., `Standard-EM-RW.json`) and attaching it to an IAM group.

### Step 1: Define Your IAM Policy in JSON

IAM policies are defined in JSON format. The policy document specifies the permissions. In this project, policy documents are stored in the `policy/` directory.

Let's say you want to create a new policy called `Standard-EM-RW`. You would first create a new JSON file, for example `policy/Standard-EM-RW.json`.

**Example `policy/Standard-EM-RW.json`:**

```json
{
    "Version": "2012-10-17",
    "Statement": [
        {
            "Sid": "ReadWriteAccessToEC2AndS3",
            "Effect": "Allow",
            "Action": [
                "ec2:Describe*",
                "ec2:StartInstances",
                "ec2:StopInstances",
                "s3:ListBucket",
                "s3:GetObject",
                "s3:PutObject",
                "s3:DeleteObject"
            ],
            "Resource": "*"
        }
    ]
}
```
> **Note:** For production environments, always follow the principle of least privilege and restrict the `Resource` to specific ARNs instead of using `*`.

### Step 2: Create the IAM Policy Resource in Terraform

Once you have the policy JSON file, you can create an `aws_iam_policy` resource in your Terraform configuration. You can add the following code to `iam_policy.tf` or create a new `.tf` file.

This example creates a policy named `Standard-EM-RW` using the `policy/Standard-EM-RW.json` file.

```terraform
# Create an IAM Policy for Standard-EM-RW access
resource "aws_iam_policy" "Standard-EM-RW-Policy" {
  name        = "Standard-EM-RW"
  path        = "/"
  description = "Read-Write access for Standard EM"
  policy      = file("policy/Standard-EM-RW.json")
}
```

### Step 3: Attach the Policy to an IAM Group

After creating the policy, you need to attach it to an IAM principal. It is a best practice to attach policies to groups rather than individual users.

The file `iam_user_group.tf` already defines a group named `system-admin-group`. We can attach our new policy to this group. Add the following `aws_iam_group_policy_attachment` resource to `iam_policy.tf`.

```terraform
# Attach the new IAM Policy to the IAM Group
resource "aws_iam_group_policy_attachment" "standard-em-rw-attachment" {
  group      = aws_iam_group.system-admin-group.name
  policy_arn = aws_iam_policy.Standard-EM-RW-Policy.arn
}
```

### Step 4: Initialize and Apply Terraform Configuration

Now that the configuration is ready, you can apply it.

1.  **Initialize Terraform**: Open your terminal in the project directory and run `terraform init` to download the necessary provider plugins.
    ```sh
    terraform init
    ```

2.  **Plan the changes**: Run `terraform plan` to see what resources Terraform will create.
    ```sh
    terraform plan
    ```

3.  **Apply the changes**: If the plan looks correct, apply the configuration.
    ```sh
    terraform apply
    ```

Terraform will prompt you for confirmation. Type `yes` to proceed. After the apply is complete, the IAM user `falcon` will be a member of the `system-admin-group`. If you followed the steps to add the new policy, this group will have both the existing `TEDEM-RO` policy and the new `Standard-EM-RW` policy attached.