//package the lambda source
//will auto zip the code
data "archive_file" "lambda" {
  type        = "zip"
  source_dir  = "${path.module}/src"
  output_path = "${path.module}/build/lambda.zip"
}

resource "aws_lambda_function" "lambda" {
    function_name = var.function_name
    role = aws_iam_role.lambda.arn
    handler = "handler.lambda_handler"
    runtime = "python3.12"
    filename         = data.archive_file.lambda.output_path
    //must add this so that when code changes, 'apply' would know
    source_code_hash = data.archive_file.lambda.output_base64sha256
    timeout          = 10
    memory_size      = 128

    environment {
      variables = {
        STAGE = var.stage
      }
    }

    depends_on = [ 
        aws_cloudwatch_log_group.lambda_cloudwatch,
        aws_iam_role_policy.lambda_logs, 
    ]
}

resource "aws_cloudwatch_log_group" "lambda_cloudwatch" {
    name = "aws/lambda/${var.function_name}"
    retention_in_days = var.log_retention_days
}