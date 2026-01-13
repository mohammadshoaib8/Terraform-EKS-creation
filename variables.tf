variable "region" {
  description = "the region name"
  default     = "ap-southeast-1"
}
variable "vpc_cidr" {
  description = "cidr range for vpc"
  default     = "10.10.0.0/16"
}
variable "tag_name" {
  description = "label to identify"
  default     = "dev"
}
variable "sub1_cidr" {
  description = "this is a public subnet1"
  default     = "10.10.0.0/24"
}
variable "sub2_cidr" {
  description = "this is a public subnet2"
  default     = "10.10.1.0/24"
}
variable "az1" {
  description = "this is availability zone1"
  default     = "ap-southeast-1a"
}
variable "az2" {
  description = "this is availability zone2"
  default     = "ap-southeast-1b"
}
variable "cluster_name" {
  description = "name for the cluster"
  default     = "mytestcluster26"
}
variable "node_group_name" {
  description = "node group name"
  default     = "testeksng"
}
variable "eks_role" {
  description = "eks role for cluster and worker node group"
  default     = "eksadminrole"
}