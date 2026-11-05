//---who can use the role

//creates a document (json policy)
//the trust policy
data "aws_iam_policy_document" "lambda_assume" {
    statement {
      actions = ["sts:AssumeRole"]

      principals {
        type = "Service"
        identifiers = ["lambda.amazonaws.com"]
      }
    }
}

//the role itself
//the one passed into lambda function
resource "aws_iam_role" "lambda_role" {
    name = "${var.function_name}-role"
    assume_role_policy = data.aws_iam_policy_document.lambda_assume.json
}

//creates another document (json policy)
//describing what the role can do 
data "aws_iam_policy_document" "lambda_logs" {
    statement {
      actions = [
        "logs:CreateLogStream",
        "logs:PutLogEvents",
      ]
      //scopes to one specific log group (not all of cloudwatch)
      resources = ["${aws_cloudwatch_log_group.lambda_cloudwatch.arn}:*"]
    }
}

//an INLINE policy (meaning its NOT a reusable standalone one)
resource "aws_iam_role_policy" "lambda_logs" {
  name = "${var.function_name}-logs"
  role = aws_iam_role.lambda_role.id
  policy = data.aws_iam_policy_document.lambda_logs.json
}