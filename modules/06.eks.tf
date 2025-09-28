resource "aws_eks_cluster" "eks" {
  name     = "${var.project_name}-${var.environment}-eks"
  role_arn = aws_iam_role.eks_cluster_role.arn

  vpc_config {
    subnet_ids = concat(
      aws_subnet.public[*].id,
      aws_subnet.private[*].id
    )

    security_group_ids = [aws_security_group.public_nodes.id]
  }

  depends_on = [
    aws_iam_role_policy_attachment.eks_cluster_AmazonEKSClusterPolicy
  ]
}


resource "aws_eks_node_group" "public_nodes" {
  cluster_name    = aws_eks_cluster.eks.name
  node_group_name = "public-nodes"
  node_role_arn   = aws_iam_role.eks_node_role.arn
  subnet_ids      = aws_subnet.public[*].id # AWS detecta todos los subnets públicos

  scaling_config {
    desired_size = 1
    max_size     = 3
    min_size     = 1
  }

  # Configuración de acceso remoto a los nodos públicos
  remote_access {
    # pongo la llave ssh
    ec2_ssh_key            = aws_key_pair.eks_key.key_name # 
    # y permito el acceso desde el SG de nodos públicos que permite mi IP
    source_security_group_ids  = [aws_security_group.public_nodes.id] # 
  }

  depends_on = [
    aws_iam_role_policy_attachment.eks_node_AmazonEKSWorkerNodePolicy,
    aws_iam_role_policy_attachment.eks_node_AmazonEKS_CNI_Policy,
    aws_iam_role_policy_attachment.eks_node_AmazonEC2ContainerRegistryReadOnly
  ]
}


resource "aws_eks_node_group" "private_nodes" {
  cluster_name    = aws_eks_cluster.eks.name
  node_group_name = "private-nodes"
  node_role_arn   = aws_iam_role.eks_node_role.arn
  subnet_ids      = aws_subnet.private[*].id # AWS detecta todos los subnets privados

  scaling_config {
    desired_size = 2
    max_size     = 3
    min_size     = 1
  }

  # No se configura remote_access porque son nodos privados
  # No se configura remote_access porque son nodos privados

  depends_on = [
    aws_iam_role_policy_attachment.eks_node_AmazonEKSWorkerNodePolicy,
    aws_iam_role_policy_attachment.eks_node_AmazonEKS_CNI_Policy,
    aws_iam_role_policy_attachment.eks_node_AmazonEC2ContainerRegistryReadOnly
  ]
}
