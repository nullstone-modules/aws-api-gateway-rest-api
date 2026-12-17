# Run: tofu test

mock_provider "ns" {
  mock_data "ns_workspace" {
    defaults = {
      block_ref = "api-abc"
      tags      = { "Stack" = "primary" }
    }
  }
  mock_data "ns_connection" {
    defaults = {
      outputs = {
        public_urls = ["https://api.example.com"]
        domain_name = "api.example.com"
      }
    }
  }
}

mock_provider "aws" {
  mock_data "aws_partition" {
    defaults = { partition = "aws" }
  }
  mock_data "aws_region" {
    defaults = { region = "us-east-1" }
  }
}

mock_provider "random" {
  mock_resource "random_string" {
    defaults = { result = "abcde" }
  }
}

variables {
  app_metadata = {
    function_arn = "arn:aws:lambda:us-east-1:123456789012:function:api-fn:live"
    invoke_arn   = "arn:aws:apigateway:us-east-1:lambda:path/2015-03-31/functions/arn:aws:lambda:us-east-1:123456789012:function:api-fn:live/invocations"
  }
}

run "buffered_by_default" {
  command = plan

  assert {
    condition = alltrue([
      for i in [resource.aws_api_gateway_integration.root-integration, resource.aws_api_gateway_integration.proxy-integration] :
      i.uri == var.app_metadata["invoke_arn"] && i.response_transfer_mode == "BUFFERED" && i.timeout_milliseconds == 29000
    ])
    error_message = "integrations must stay buffered by default"
  }
}

run "buffered_without_function_arn" {
  command = plan

  variables {
    app_metadata = { invoke_arn = "arn:aws:apigateway:us-east-1:lambda:path/2015-03-31/functions/arn:aws:lambda:us-east-1:123456789012:function:api-fn/invocations" }
  }
}

run "streaming" {
  command = plan

  variables {
    enable_response_streaming = true
  }

  assert {
    condition = alltrue([
      for i in [resource.aws_api_gateway_integration.root-integration, resource.aws_api_gateway_integration.proxy-integration] :
      i.uri == "arn:aws:apigateway:us-east-1:lambda:path/2021-11-15/functions/arn:aws:lambda:us-east-1:123456789012:function:api-fn:live/response-streaming-invocations"
      && i.response_transfer_mode == "STREAM" && i.timeout_milliseconds == 900000
    ])
    error_message = "both integrations must stream through InvokeWithResponseStream"
  }
}
