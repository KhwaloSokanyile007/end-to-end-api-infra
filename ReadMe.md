# **End-to-End Serverless API Infrastructure (Terraform)**

This project deploys a secure, multi-layered serverless architecture on AWS using Terraform. It demonstrates how to route traffic through public and private API Gateways across multiple subnets, allowing controlled data flow between Lambda functions and S3 for data processing and storage.

__please note: this is infrastructure only, you would still need to develop the api's for end to end connection__

# **The infrastructure supports the following flow:**

### Client Request → Public API Gateway

### Public API Gateway → Lambda Function (Private Subnet with Egress)

### Private Subnet Lambda Function → Isolated Subnet Lambda Function (via Private API Gateway)

### Isolated Subnet Lambda Function → S3 Bucket (stores processed data)

### Isolated Subnet Lambda Function → Private Subnet Lambda Function (returns result)

### Private Subnet Lambda Function → Client (returns non-sensitive data)

END-TO-END-API-INFRA/
│
├── dev/
│ ├── backend.tf
│ ├── locals.tf
│ ├── main.tf
│ ├── outputs.tf
│ ├── provider.tf
│ ├── tfplan
│ └── variables.tf
│
├── modules/
│ ├── intra-lambda/
│ ├── private-api-gateway/
│ ├── private-lambda/
│ ├── public-api-gateway/
│ ├── s3/
│ ├── security-groups/
│ ├── vpc/
│ ├── vpc-endpoints/
│ └── waf/
│
├── .gitignore
└── README.md

### Initialize Terraform to download providers and modules:
### terraform init
![Terraform Init](images/c1.png)

__please note: you must have an existing s3 bucket and dynamo table to store state and lock it__

### Create and review the execution plan:
### terraform plan -out=tfplan
![Terraform Plan](images/c2.png)

### Apply the plan to deploy all infrastructure:
### terraform apply tfplan
![Terraform Apply](images/c3.png)

### Terraform will begin provisioning the infrastructure and show progress in your terminal.
![Terraform Deploying](images/c3.png)

### When the deployment completes, Terraform confirms that all resources are provisioned.
![Terraform Done](images/c4.png)

### To destroy the infrastructure when testing is complete:
### terraform destroy
![Terraform Destroy](images/c5.png)

### Terraform will prompt for confirmation before deleting resources.
![Terraform Destroy Prompt](images/c5.png)

### After destroy completes, all resources are cleaned up successfully.
![Terraform Destroy Done](images/c6.png)

# **Security Highlights:**

### AWS WAFv2 WebACL with managed rule sets (common threat protections)

### VPC isolation between public, private, and isolated subnets

### Least privilege IAM policies for Lambda and API Gateway roles

### S3 bucket encryption and private access only

### No direct internet access for private or isolated subnets

# **Technologies Used:**

### Terraform – Infrastructure as Code

### AWS Lambda – Serverless compute

### API Gateway (Public & Private) – API routing and isolation

### AWS WAFv2 – Web application firewall protection

### S3 – Data storage

### VPC & Endpoints – Secure network segmentation

# Author:
## Khwalo Sokanyile
## Infrastructure-as-Code | DevOps | Cloud Automation