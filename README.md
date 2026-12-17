# aws-api-gateway-rest-api
Creates an API Gateway REST API and mapping so that requests to a path are routed to an application.

## Connections

### cognito-user-pool (optional)
Contract: `datastore/aws/cognito`

When a Cognito user pool is connected, the API Gateway secures all routes with a Cognito user pool authorizer
(`COGNITO_USER_POOLS`). When the connection is absent, the routes remain open (`NONE`).

## Response streaming

Set `enable_response_streaming = true` to stream responses instead of buffering them. Default: `false`.

- The application must write the Lambda response streaming format. Otherwise, requests fail with a 500.
- Streams last up to 15 minutes, limited by the application's `timeout` (default: 3 seconds).
- Idle streams close after 5 minutes (`REGIONAL`, `PRIVATE`) or 30 seconds (`EDGE`).
- The setting applies to every route in `paths`.
