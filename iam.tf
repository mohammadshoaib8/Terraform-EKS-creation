# IAM Role for EKS Cluster + Node Group (learning purpose)

resource "aws_iam_role" "eksrole" {
  name = var.eks_role

  # WHO can assume this role (EKS + EC2)
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Principal = {
          Service = [
            "eks.amazonaws.com",
            "ec2.amazonaws.com"
          ]
        }
        Action = "sts:AssumeRole"
      }
    ]
  })
}

# ----- Attach required AWS managed policies -----

# EKS control plane permissions
resource "aws_iam_role_policy_attachment" "eks_cluster_policy" {
  role       = aws_iam_role.eksrole.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonEKSClusterPolicy"
}

# Worker node permissions
resource "aws_iam_role_policy_attachment" "worker_node_policy" {
  role       = aws_iam_role.eksrole.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonEKSWorkerNodePolicy"
}

# CNI networking permissions
resource "aws_iam_role_policy_attachment" "cni_policy" {
  role       = aws_iam_role.eksrole.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonEKS_CNI_Policy"
}

# ECR image pull permissions
resource "aws_iam_role_policy_attachment" "ecr_policy" {
  role       = aws_iam_role.eksrole.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryReadOnly"
}
