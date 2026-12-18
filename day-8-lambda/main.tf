resource "aws_lambda_function" "mehz" {
  function_name = "function_lambda"
  role          = aws_iam_role.iam_for_lambda.arn #role attached to lambda
  handler       = "lambda_function.lambda_handler"
  runtime       = "python3.9"

  filename = "lambda.zip"

  source_code_hash = filebase64sha256("lambda.zip")
}



### Creation of roles ###
resource "aws_iam_role" "iam_for_lambda" {
  name = "lambda-iam-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "lambda.amazonaws.com"
        }
      },
    ]
  })
}


### creation of policy for lambda and attaching it to the role ###
resource "aws_iam_role_policy" "policy_for_lambda" {
  name = "policy_for_lambda"
  role = aws_iam_role.iam_for_lambda.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = [
          "logs:CreateLogGroup",
          "logs:CreateLogStream",
          "logs:PutLogEvents",
            
        ]
        Effect   = "Allow"
        Resource = "*"
      },
    ]
  })
}

###### Event bridge IAM role #######
resource "aws_iam_role" "scheduler_role" {
  name = "schedule-role-eventbridge"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Effect = "Allow"

        Principal = {
          Service = "scheduler.amazonaws.com"
        }

        Action = "sts:AssumeRole"
      }
    ]
  })
}

###### IAM policy for EventBridge scheduler role ###
resource "aws_iam_role_policy" "scheduler_policy" {
  name = "eb-schedule_policy"
  role = aws_iam_role.scheduler_role.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = [
          "lambda:InvokeFunction"
        ]
        Effect   = "Allow"
        Resource = "*"
      },
    ]
  })
}




resource "aws_scheduler_schedule" "job" {
  name                = "run-lambda"
  schedule_expression = "cron(0 12 ? * FRI *)"
  schedule_expression_timezone = "Asia/Kolkata"
  flexible_time_window { mode = "OFF" }
  target { 
    arn = aws_lambda_function.mehz.arn
      role_arn = aws_iam_role.scheduler_role.arn 
      }
}


###  S3 EVENT BRIDGE Rule to trigger Lambda

#creating s3 bucket

resource "aws_s3_bucket" "my_bucket" {
  bucket = "my-eventbridge-bucket-day8"
}

# Enable EventBridge notifications on S3

resource "aws_s3_bucket_notification" "bucket_notification" {
  bucket      = aws_s3_bucket.my_bucket.id
  eventbridge = true
}

#Create EventBridge rule

resource "aws_cloudwatch_event_rule" "s3_event_rule" {
  name        = "s3-upload-event"
  description = "Trigger Lambda when an object is uploaded to S3"

  event_pattern = jsonencode({
    source = ["aws.s3"]

    detail-type = [
      "Object Created"
    ]

    detail = {
      bucket = {
        name = [
          aws_s3_bucket.my_bucket.id
        ]
      }
    }
  })
}

#Create EventBridge target

resource "aws_cloudwatch_event_target" "lambda_target" {
  rule      = aws_cloudwatch_event_rule.s3_event_rule.name
  target_id = "SendToLambda"
  arn       = aws_lambda_function.mehz.arn
}

#Give EventBridge permission to invoke Lambda

resource "aws_lambda_permission" "allow_eventbridge" {
  statement_id  = "AllowExecutionFromEventBridge"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.mehz.function_name
  principal     = "events.amazonaws.com"
  source_arn    = aws_cloudwatch_event_rule.s3_event_rule.arn
}