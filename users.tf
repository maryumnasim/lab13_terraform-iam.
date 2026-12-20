resource "aws_iam_user" "alice" {
  name = "dev-alice"
  path = "/users/"
}

resource "aws_iam_user" "bob" {
  name = "dev-bob"
  path = "/users/"
}

resource "aws_iam_group_membership" "developers" {
  name = "developers-membership"
  users = [
    aws_iam_user.alice.name,
    aws_iam_user.bob.name,
  ]
  group = aws_iam_group.developers.name
}

output "users" {
  value = [
    aws_iam_user.alice.arn,
    aws_iam_user.bob.arn,
  ]
}
