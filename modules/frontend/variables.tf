variable "name" {
  description = "Base name for the frontend stack."
  type        = string
}

variable "domain_name" {
  description = "Optional custom domain for CloudFront."
  type        = string
  default     = null
}

variable "acm_certificate_arn" {
  description = "ACM certificate ARN in us-east-1. Required if domain is provided."
  type        = string
  default     = null
}

variable "index_document" {
  description = "Default root object."
  type        = string
  default     = "index.html"
}

variable "tags" {
  description = "Tags applied to resources."
  type        = map(string)
  default     = {}
}
