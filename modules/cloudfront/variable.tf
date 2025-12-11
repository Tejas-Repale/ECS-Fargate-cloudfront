variable "origin_domain_name" {
  description = "Origin domain name (ALB DNS name)"
  type        = string
}

variable "origin_protocol_policy" {
  description = "Protocol CloudFront uses to talk to origin (http-only or https-only)"
  type        = string
  default     = "http-only"
}

variable "aliases" {
  description = "List of custom domain names for CloudFront (optional)"
  type        = list(string)
  default     = []
}

variable "acm_certificate_arn" {
  description = "ACM certificate ARN in us-east-1 for CloudFront viewer (required if aliases provided)"
  type        = string
  default     = ""
}

variable "default_root_object" {
  type    = string
  default = ""
}

variable "price_class" {
  description = "CloudFront price class"
  type        = string
  default     = "PriceClass_100"
}

variable "comment" {
  type    = string
  default = "CloudFront distribution for ALB origin"
}

variable "enabled" {
  type    = bool
  default = true
}
