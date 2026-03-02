# Secure S3 Data Lake with Encryption, Logging & Least-Privilege IAM (Terraform)

Infrastructure-as-Code implementation of a hardened AWS S3 storage architecture designed to eliminate common cloud misconfiguration risks.

This project provisions a secure-by-default AWS S3 data lake using Terraform, enforcing encryption, transport security, access controls, logging, and audit monitoring aligned with cloud security best practices.

---

## 🔐 Project Objective

To implement a secure Amazon S3 data storage architecture that:

- Prevents public exposure
- Enforces encryption at rest and in transit
- Restricts access using least privilege IAM
- Enables full object-level monitoring
- Implements server access logging
- Eliminates common S3 misconfiguration risks

All infrastructure is deployed via Terraform to ensure repeatability, compliance, and policy enforcement.

---

## 🏗 Architecture Components

This solution provisions:

- Secure S3 Data Bucket (sensitive storage)
- Dedicated S3 Access Log Bucket
- CloudTrail Log Bucket
- AWS KMS Key (SSE-KMS encryption)
- Least-Privilege IAM Role & Policy
- CloudTrail Trail with Object-Level Data Events
- Bucket Policies enforcing HTTPS and encryption controls

---

## 🛡 Security Controls Implemented

### 1️⃣ Encryption at Rest (SSE-KMS)
- Dedicated AWS KMS key
- `aws:kms` encryption enforced
- Bucket Key enabled for performance optimization

### 2️⃣ Encryption in Transit (HTTPS-Only)
Bucket policy denies:
- All requests where `aws:SecureTransport = false`

### 3️⃣ Mandatory Encrypted Uploads
Bucket policy denies:
- Uploads without encryption header
- Uploads not using `aws:kms`
- Uploads not using the approved KMS key ARN

### 4️⃣ Public Access Block Protection
All four controls enabled:
- BlockPublicAcls
- IgnorePublicAcls
- BlockPublicPolicy
- RestrictPublicBuckets

### 5️⃣ Server Access Logging
- Data bucket logs to dedicated log bucket
- Log delivery permissions restricted
- Separate log storage improves monitoring and audit integrity

### 6️⃣ CloudTrail Object-Level Monitoring
- S3 object-level (data events) enabled
- Read/Write events captured
- Multi-region trail
- Log file validation enabled

### 7️⃣ Least-Privilege IAM
- Custom IAM role
- Scoped S3 access (no wildcard resource permissions)
- KMS permissions limited to specific key
- No broad `"*"` resource policies

---

## 📂 Terraform Project Structure
.
├── providers.tf
├── variables.tf
├── locals.tf
├── kms.tf
├── s3.tf
├── iam.tf
├── cloudtrail.tf
├── outputs.tf
├── terraform.tfvars.example
└── .gitignore


---

## 🚀 Deployment Instructions

### 1️⃣ Clone Repository

```bash
git clone https://github.com/Taiwojustice1987/secure-s3-data-lake-terraform.git
cd secure-s3-data-lake-terraform

Configure Variables

cp terraform.tfvars.example terraform.tfvars

Update:

Globally unique S3 bucket names

Your AWS account ID

IAM principal ARN

3️⃣ Initialize Terraform
terraform init
4️⃣ Validate & Plan
terraform validate
terraform plan
5️⃣ Deploy Infrastructure
terraform apply
🔍 Post-Deployment Validation
Confirm KMS Encryption
aws s3api get-bucket-encryption --bucket <data-bucket-name>
Confirm Public Access Block
aws s3api get-public-access-block --bucket <data-bucket-name>
Confirm Bucket Policy Enforcement
aws s3api get-bucket-policy --bucket <data-bucket-name>
Confirm Server Access Logging
aws s3api get-bucket-logging --bucket <data-bucket-name>
Confirm CloudTrail Object-Level Logging
aws cloudtrail get-event-selectors --trail-name <trail-name>
🧠 Security Design Principles Applied

Zero Trust Architecture

Least Privilege Access Control

Defense-in-Depth

Secure-by-Default Configuration

Misconfiguration Prevention

Infrastructure-as-Code Enforcement

Continuous Audit & Monitoring

Cloud Security Best Practices

⚠ Why This Matters

S3 misconfigurations remain one of the most common causes of cloud data breaches.

This implementation demonstrates how to:

Embed preventative controls directly into infrastructure provisioning

Enforce encryption and secure transport at policy level

Eliminate public exposure risks

Enable full audit visibility of object-level operations

Operationalize DevSecOps security principles

🎯 Skills Demonstrated

AWS Security Engineering

Terraform (Infrastructure as Code)

IAM Least Privilege Design

KMS Key Management

S3 Policy Enforcement

CloudTrail Data Event Logging

Secure Logging Architecture

Cloud Misconfiguration Risk Mitigation

👤 Author

Taiwo Justice Olorunlana
Cloud Security | DevSecOps | Infrastructure Security Engineering

GitHub: https://github.com/Taiwojustice1987