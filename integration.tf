locals {
  // Streaming uses a different Lambda API (InvokeWithResponseStream) than the buffered invoke_arn.
  // function_arn already includes the alias when the app routes through one.
  // It is only read when streaming because older app modules may not emit it.
  integration_uri = (
    var.enable_response_streaming
    ? "arn:${local.partition}:apigateway:${local.region}:lambda:path/2021-11-15/functions/${var.app_metadata["function_arn"]}/response-streaming-invocations"
    : local.invoke_arn
  )

  // The provider keeps the previous mode if this is unset, so BUFFERED must be explicit.
  response_transfer_mode = var.enable_response_streaming ? "STREAM" : "BUFFERED"

  // Both values are the maximum without a quota increase. When streaming, the Lambda timeout is the effective limit.
  integration_timeout_ms = var.enable_response_streaming ? 900000 : 29000
}
