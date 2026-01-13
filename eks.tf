resource "aws_eks_cluster" "testeks" {
  name     = var.cluster_name
  role_arn = aws_iam_role.eksrole.arn
  depends_on = [
    aws_iam_role_policy_attachment.eks_cluster_policy
  ]
  vpc_config {
    subnet_ids = [
      aws_subnet.testsub1.id,
      aws_subnet.testsub2.id
    ]
  }

}
resource "aws_eks_node_group" "testng" {
  cluster_name    = aws_eks_cluster.testeks.name
  node_group_name = var.node_group_name
  instance_types  = ["t3.micro"]
  subnet_ids = [
    aws_subnet.testsub1.id,
    aws_subnet.testsub2.id
  ]
  scaling_config {
    desired_size = 2
    max_size     = 3
    min_size     = 2
  }
  node_role_arn = aws_iam_role.eksrole.arn

  depends_on = [
    aws_iam_role_policy_attachment.worker_node_policy,
    aws_iam_role_policy_attachment.cni_policy,
    aws_iam_role_policy_attachment.ecr_policy
  ]
}