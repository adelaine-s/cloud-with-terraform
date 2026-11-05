Complete serverless tutorial
https://www.youtube.com/watch?v=5rG-YgTHMC8

DATA source is something tf reads or computes to get values it can use elsewhere

.this

- only use when there's only one resource of that type
- it is better to use a clear `aws_lambda_function.lambda.function_name` instead

- doesn't create

###### Types of identifier

ARN (aws universal address)

```yaml
#guideline
arn:aws:<service>:<region>:<account>:<resource> :

#examples
arn:aws:iam::123456789012:role/my-function-role
arn:aws:logs:us-east-1:123456789012:log-group:/aws/lambda/my-function
arn:aws:lambda:us-east-1:123456789012:function:my-function
```

rule of thumb help

- iam policy documents
- resources [...]

id (from terraform)

How to know which on to use

- Look up the argument in the Terraform AWS provider docs. Each argument says what it expects (“name of the role”, “ARN of the role”, “ID of the VPC”). The “Attribute Reference” section at the bottom of each resource page tells you what id, arn, name and so on contain for that resource.

## THE ORDER

what would the order be if you were to create all resources by hand?

1. `data "archive_file" "lambda_zip"` package python file
2. IAM (json policy + role)
3. Lambda
4. API Gateway
