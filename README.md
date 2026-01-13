# 🚀 Amazon EKS Cluster using Terraform

This repository contains Terraform code to create an **Amazon EKS cluster** with a **managed node group (t3.micro)** from scratch.

The project is designed for **learning, practice, and interview preparation**.

---

## 🧱 Architecture Overview

- 🟢 Amazon EKS Control Plane
- 🟢 Custom VPC
- 🟢 Public Subnets (2 AZs)
- 🟢 Managed Node Group (2 × t3.micro)
- 🟢 IAM Roles & Policies
- 🟢 Kubernetes access via `kubectl`

---

## 🛠️ Tools Used

| Tool | Purpose |
|----|----|
| 🟦 Terraform | Infrastructure as Code |
| ☁️ AWS | Cloud Provider |
| 🧰 kubectl | Kubernetes CLI |
| 🐙 Git & GitHub | Version Control |

---

## 📂 Project Structure

```bash
.
├── provider.tf
├── variables.tf
├── vpc.tf
├── iam.tf
├── eks.tf
├── outputs.tf
└── README.md


⚙️ Prerequisites
✅ AWS Account
✅ AWS CLI configured
✅ Terraform >= 1.3
✅ kubectl installed

aws --version
terraform version
kubectl version --client

🚀 How to Deploy
1️⃣ Initialize Terraform
terraform init
🟢 Output:
Terraform has been successfully initialized!

2️⃣ Review Execution Plan
terraform plan
🟡 Sample Output:
Plan: 18 to add, 0 to change, 0 to destroy.

3️⃣ Apply Configuration
terraform apply
🟢 Confirm:
Enter a value: yes

🟢 Final Output:
Apply complete! Resources: 18 added, 0 changed, 0 destroyed.

🔐 Configure kubectl Access
aws eks update-kubeconfig \
  --region ap-south-1 \
  --name mytestcluster26

kubectl get nodes

🧹 Cleanup (Important)
To avoid AWS charges:
terraform destroy


🙌 Author

👤 Mohammad Shoaib
💼 AWS & DevOps Engineer
www.linkedin.com/in/mohammadshoaib8
