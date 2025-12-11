variable "region" {
  description = "AWS region"
  type        = string
  default     = "ap-south-1"
}

variable "vpc_cidr" {
  description = "CIDR for main VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnets" {
  description = "Map of AZ => CIDR for public subnets"
  type        = map(string)
  default = {
    "ap-south-1a" = "10.0.1.0/24"
    "ap-south-1b" = "10.0.2.0/24"
  }
}

variable "task_execution_role_name" {
  description = "ECS task execution role name"
  type        = string
  default     = "ecsTaskExecutionRole"
}

variable "alb_name" {
  description = "Name of the ALB"
  type        = string
  default     = "ecs-fargate-alb"
}

variable "alb_listener_port" {
  description = "ALB listener port"
  type        = number
  default     = 80
}

variable "health_check_path" {
  description = "ALB Target Group health check path"
  type        = string
  default     = "/"
}

variable "alb_ingress_cidrs" {
  description = "CIDR blocks allowed to access ALB"
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "ecs_cluster_name" {
  description = "Name of ECS cluster"
  type        = string
  default     = "fargate-cluster"
}

variable "task_cpu" {
  description = "CPU units for Fargate task"
  type        = string
  default     = "256"
}

variable "task_memory" {
  description = "Memory for Fargate task (MB)"
  type        = string
  default     = "512"
}

variable "container_image" {
  description = "Container image for ECS service"
  type        = string
  default     = "nginx:latest"
}

variable "container_port" {
  description = "Container port to expose"
  type        = number
  default     = 80
}

variable "desired_count" {
  description = "Number of tasks in ECS service"
  type        = number
  default     = 1
}

variable "cloudfront_aliases" {
  type = list(string)
  default = []
}

variable "cloudfront_acm_arn" {
  description = "ACM certificate ARN in us-east-1 for CloudFront (if using custom domain)"
  type        = string
  default     = ""
}

variable "cloudfront_default_root_object" {
  type    = string
  default = ""
}

variable "cloudfront_price_class" {
  type    = string
  default = "PriceClass_100"
}
