variable "app_metadata" {
  description = <<EOF
Nullstone automatically injects metadata from the app module into this module through this variable.
This variable is a reserved variable for capabilities.
EOF

  type    = map(string)
  default = {}
}

locals {
  invoke_arn = var.app_metadata["invoke_arn"]
}

variable "path" {
  type        = string
  default     = ""
  description = <<EOF
The path to route to this application. Any requests to the API Gateway beginning with this path will be routed to this application.
This variable is being deprecated in favor of the "paths" variable. Please use the "paths" variable instead.
EOF
}

variable "paths" {
  type        = set(string)
  default     = []
  description = <<EOF
The paths to route to this application. Any requests to the API Gateway beginning with any of these paths will be routed to this application.
EOF
}


variable "endpoint_types" {
  type        = list(string)
  default     = ["REGIONAL"]
  description = <<EOF
A list of endpoint types to configure. Valid values that can be included in the list are "EDGE", "REGIONAL", and "PRIVATE".
NOTE: Using EDGE can cause issues when destroying the Certificate attached to the API Gateway. See https://repost.aws/questions/QUSFWvstLxTeGDHf6Xc7hGjw/api-gateway-cannot-remove-acm-certificate
EOF
}

variable "enable_response_streaming" {
  type        = bool
  default     = false
  description = <<EOF
Stream responses to the client instead of buffering them, for up to 15 minutes and beyond the 10MB payload limit.
The application must use the Lambda response streaming format (e.g. `awslambda.streamifyResponse` with `awslambda.HttpResponseStream.from`).
Otherwise, the API Gateway responds with a 500 error.
EOF
}
