# 0.4.0 (Dec 17, 2026)
* Add `enable_response_streaming` to stream Lambda responses to the client. Defaults to `false` (buffered).

# 0.3.1 (Dec 01, 2026)
* Redeploy the API when the Lambda integration target changes, so the stage follows the app when it starts or stops routing through an alias. Existing APIs redeploy once on the next apply.

# 0.3.0 (Jun 18, 2026)
* Add optional `cognito-user-pool` connection (contract `datastore/aws/cognito`). When connected, the API Gateway secures all routes with a Cognito user pool authorizer.

# 0.2.0 (Aug 19, 2025)
* Switch REST API to create REGIONAL endpoint instead of EDGE by default.

# 0.1.3 (Jan 08, 2025)
* Emit all public URLs.

# 0.1.2 (Jan 08, 2025)
* Set default `var.path = ""` so it's not required for user to configure.

# 0.1.1 (Jan 08, 2025)
* Set default `var.paths = []` so it's not required for user to configure.

# 0.1.0 (Jan 08, 2025)
* Initial draft
