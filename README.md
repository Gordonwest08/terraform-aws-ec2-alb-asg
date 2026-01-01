# Terraform AWS EC2 + ALB + Auto Scaling Project

## 📌 Project Overview

This project demonstrates how to provision a **production-style, highly available web architecture on AWS using Terraform**.

The infrastructure includes:
- EC2 instances
- Application Load Balancer (ALB)
- Auto Scaling Group (ASG)
- IAM roles for SSM access
- Security Groups designed with least privilege
- CloudWatch monitoring and scaling policies

The goal of this project is to apply **real-world Infrastructure as Code (IaC) practices**, not just exam-level Terraform usage.

---

## 🏗️ Architecture Diagram (Logical)

##
Internet
|
v
Application Load Balancer
|
Target Group
|
Auto Scaling Group
|
EC2 Instances (Amazon Linux 2023)
##

---

## 🧰 Technologies Used

- **Terraform**
- **AWS EC2**
- **Application Load Balancer (ALB)**
- **Auto Scaling Group (ASG)**
- **IAM (SSM access)**
- **CloudWatch (metrics & alarms)**
- **Amazon Linux 2023**

---

## 🚀 Project Phases & Implementation Steps

### Phase 1 — Requirements & Use Case
- Linux-based web application
- Stateless EC2 instances
- Must scale automatically
- Infrastructure fully managed via Terraform

---

### Phase 2 — Provider & Variables
- AWS provider configured
- Inputs abstracted using:
  - `variables.tf`
  - `terraform.tfvars`

This follows the **DRY (Don't Repeat Yourself)** principle.

---

### Phase 3 — AMI Selection
- Used `data "aws_ami"` to dynamically fetch the latest Amazon Linux 2023 AMI
- Avoided hardcoding AMI IDs (region-safe and future-proof)

---

### Phase 4 — Networking
- Used **default VPC** for simplicity
- Dynamically fetched subnets and availability zones
- ALB deployed across **multiple AZs** (AWS requirement)

---

### Phase 5 — Security Groups (Critical)
- ALB Security Group:
  - Allows HTTP/HTTPS from the internet
- EC2 Security Group:
  - Allows traffic **only from ALB**
- Followed **least privilege** and **defense-in-depth**

---

### Phase 6 — IAM & SSM Access
- Created IAM role for EC2
- Attached `AmazonSSMManagedInstanceCore`
- Enabled **SSM Session Manager**
- No SSH keys or port 22 exposure

---

### Phase 7 — EC2 & User Data
- User data installs and starts Nginx automatically
- Ensures immutable, repeatable builds
- No manual server configuration

---

### Phase 8 — Storage (EBS)
- Used `gp3` root volume
- Explicitly defined storage configuration
- Prepared for production resizing and monitoring

---

### Phase 9 — AMI Creation (Learning Phase)
- Created AMI from EC2 using Terraform
- Demonstrated image-based deployment concepts

> ⚠️ In real production pipelines, AMIs are usually built with **Packer**, not Terraform.

---

### Phase 10 — Auto Scaling Group
- Launch Template created from AMI
- Auto Scaling Group configured across AZs
- Instances automatically register with Target Group

---

### Phase 11 — Load Balancer & Traffic
- Application Load Balancer created
- Listener and Target Group configured
- Traffic tested via ALB DNS endpoint

---

### Phase 12 — Scaling & Monitoring
- Target tracking scaling policy:
  - Based on ASG average CPU utilization
- CloudWatch metrics observed during load testing
- Scaling triggered via ALB traffic

---

## 🧪 Testing

### Load Testing via Bash
```bash
#!/bin/bash

while true; do
  for i in {1..50}; do
    curl http://<ALB_DNS_NAME> > /dev/null &
  done
  wait
done


---





