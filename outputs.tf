output "vpc_id" {
  value = aws_vpc.testvpc.id
}
output "sub1_id" {
  value = aws_subnet.testsub1.id
}
output "sub2_id" {
  value = aws_subnet.testsub2.id
}
output "igw_id" {
  value = aws_internet_gateway.testigw.id
}
output "aws_eks_cluster_id" {
  value = aws_eks_cluster.testeks.id
}
output "aws_eks_node_group_id" {
  value = aws_eks_node_group.testng.id
}