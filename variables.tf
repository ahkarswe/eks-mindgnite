variable "aws_account_id" {
  description = "AWS account Terraform is allowed to modify. This protects against using the wrong account."
  type        = string
  default     = "429502077831"
}

variable "aws_region" {
  description = "AWS Region for the EKS cluster and VPC."
  type        = string
  default     = "ap-southeast-2"
}

variable "cluster_name" {
  description = "Name for the EKS cluster and related resources."
  type        = string
  default     = "mind-eks"
}

variable "cluster_version" {
  description = "Kubernetes minor version. Update this as newer supported versions become available."
  type        = string
  default     = "1.37"
}

variable "cluster_endpoint_public_access_cidrs" {
  description = "Your public IPv4 CIDR(s), usually your-public-ip/32, allowed to reach the Kubernetes API endpoint."
  type        = list(string)

  validation {
    condition = length(var.cluster_endpoint_public_access_cidrs) > 0 && alltrue([
      for cidr in var.cluster_endpoint_public_access_cidrs : cidr != "0.0.0.0/0" && cidr != "::/0"
    ])
    error_message = "Set at least one specific trusted CIDR; unrestricted public API access is not allowed."
  }
}

variable "node_instance_types" {
  description = "EC2 instance types for the managed node group."
  type        = list(string)
  default     = ["t3.small"]
}

variable "node_min_size" {
  description = "Minimum number of worker nodes."
  type        = number
  default     = 2
}

variable "node_desired_size" {
  description = "Initial and desired number of worker nodes."
  type        = number
  default     = 2
}

variable "node_max_size" {
  description = "Maximum number of worker nodes."
  type        = number
  default     = 3
}
