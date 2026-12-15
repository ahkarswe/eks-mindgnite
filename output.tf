output "cluster_name" {
  description = "EKS cluster name."
  value       = module.eks.cluster_name
}
output "cluster_endpoint" {
  description = "Kubernetes API endpoint."
  value       = module.eks.cluster_endpoint
}
output "cluster_region" {
  description = "AWS Region containing the cluster."
  value       = var.aws_region
}

output "vpc_id" {
  description = "VPC created for the cluster."
  value       = module.vpc.vpc_id
}

output "aws_load_balancer_controller_role_arn" {
  description = "IRSA role ARN used by the AWS Load Balancer Controller in kube-system."
  value       = aws_iam_role.aws_load_balancer_controller.arn
}
