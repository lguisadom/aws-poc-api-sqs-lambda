resource "aws_sqs_queue" "notifications" {
  name = "${local.name_prefix}-notifications"

  # AWS recommends at least 6x the Lambda timeout (10s), plus the batching
  # window if one is set (none here). A shorter value risks redelivering a
  # message that is still being processed.
  visibility_timeout_seconds = 60

  # 4 days retention. Standard SQS default, enough for an outage window.
  message_retention_seconds = 345600

  # Long polling: reduces empty receives and SQS API cost.
  receive_wait_time_seconds = 10
}
