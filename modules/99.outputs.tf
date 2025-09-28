output "vpc_id" {
  description = "ID de la VPC creada"
  value       = aws_vpc.main.id
}

output "public_subnets" {
  description = "IDs de las subnets públicas"
  value       = aws_subnet.public[*].id
}

output "private_subnets" {
  description = "IDs de las subnets privadas"
  value       = aws_subnet.private[*].id
}


output "public_sg_id" {
  description = "Security Group para nodos públicos"
  value       = aws_security_group.public_nodes.id
}

output "private_sg_id" {
  description = "Security Group para nodos privados"
  value       = aws_security_group.private_nodes.id
}


output "eks_cluster_name" {
  description = "Nombre del cluster EKS"
  value       = aws_eks_cluster.eks.name
}

output "eks_cluster_endpoint" {
  description = "Endpoint del cluster EKS"
  value       = aws_eks_cluster.eks.endpoint
}

output "eks_cluster_ca" {
  description = "Certificado del cluster EKS (CA)"
  value       = aws_eks_cluster.eks.certificate_authority[0].data
  sensitive   = true
}

output "public_nodegroup_name" {
  description = "Nombre del Node Group público"
  value       = aws_eks_node_group.public_nodes.node_group_name
}

output "private_nodegroup_name" {
  description = "Nombre del Node Group privado"
  value       = aws_eks_node_group.private_nodes.node_group_name
}

output "ssh_key_name" {
  description = "Nombre de la key usada en los nodos"
  value       = aws_key_pair.eks_key.key_name
}
