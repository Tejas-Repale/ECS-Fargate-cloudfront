locals {
  viewer_certificate = (
    length(var.aliases) > 0 && var.acm_certificate_arn != ""
  ) ? {
    acm_certificate_arn            = var.acm_certificate_arn
    ssl_support_method             = "sni-only"
    minimum_protocol_version       = "TLSv1.2_2021"
  } : null
}

resource "aws_cloudfront_distribution" "this" {
  enabled             = var.enabled
  comment             = var.comment
  price_class         = var.price_class
  default_root_object = var.default_root_object

  origin {
    domain_name = var.origin_domain_name
    origin_id   = "alb-${replace(var.origin_domain_name, ".", "-")}"

    custom_origin_config {
      http_port              = 80
      https_port             = 443
      origin_protocol_policy = var.origin_protocol_policy
      origin_ssl_protocols   = ["TLSv1.2"]
    }
  }

  default_cache_behavior {
    target_origin_id       = "alb-${replace(var.origin_domain_name, ".", "-")}"
    viewer_protocol_policy = "allow-all"        # you can set redirect-to-https if you want
    allowed_methods        = ["GET", "HEAD", "OPTIONS"]
    cached_methods         = ["GET", "HEAD"]
    compress               = true

    forwarded_values {
      query_string = false

      cookies {
        forward = "none"
      }
    }

    min_ttl     = 0
    default_ttl = 60
    max_ttl     = 86400
  }

  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }

  # Attach viewer certificate only if aliases + cert provided
  dynamic "viewer_certificate" {
    for_each = local.viewer_certificate == null ? [] : [local.viewer_certificate]
    content {
      acm_certificate_arn            = viewer_certificate.value.acm_certificate_arn
      ssl_support_method             = viewer_certificate.value.ssl_support_method
      minimum_protocol_version       = viewer_certificate.value.minimum_protocol_version
    }
  }

  # optional aliases
  aliases = var.aliases

  tags = {
    Name = "cloudfront-for-alb"
  }
}
