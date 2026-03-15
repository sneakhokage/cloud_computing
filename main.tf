provider "aws" {
  region     = "eu-north-1"
  access_key = "***"
  secret_key = "***"
}

resource "aws_iam_policy" "location_policy" {
  name = "az104-02-location-policy"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action   = "ec2:RunInstances"
        Effect   = "Deny"
        Resource = "*"
        Condition = {
          StringNotEquals = {
            "aws:RequestedRegion" = "eu-north-1"
          }
        }
      }
    ]
  })
}

resource "aws_iam_group_policy_attachment" "attach_location_policy" {
  group      = "az104-01a-g1"
  policy_arn = aws_iam_policy.location_policy.arn
}