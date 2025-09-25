# Automated Web Server Deployment on AWS

This project demonstrates an automated setup of a web server on AWS using **Terraform** for infrastructure provisioning and **Ansible** for server configuration. It showcases how Infrastructure as Code (IaC) and automation tools can drastically reduce deployment time and ensure consistent environments.

---

## **Project Overview**

- **Infrastructure Provisioning:** Terraform is used to create the necessary AWS resources including EC2 instances, key pairs, and security groups.
- **Configuration Management:** Ansible is used to configure the web server on the EC2 instance, install and start Nginx, and deploy a custom `index.html` page.
- **Automation Benefits:** Automating deployment reduces manual setup, eliminates human errors, and allows you to spin up environments quickly.

---

## **Architecture**

1. **Control Node (Ansible):** A single EC2 instance that runs Ansible playbooks to configure other EC2 instances.
2. **Web Server Node:** EC2 instance where Nginx is installed and configured automatically via Ansible.
3. **Security Groups:** Configured to allow SSH access to the control node and HTTP access to the web server.
4. **Key Pair:** SSH key is generated to securely connect from the control node to the web server.

---

## **Files & Structure**

Automated-web-server-project/
├── terraform/
│ ├── provider.tf
│ ├── main.tf
│ ├── key-pair.tf
│ └── output.tf
├── ansible/
│ ├── inventory.ini
│ └── playbook.yml
├── .gitignore
└── README.md



- **terraform/** → Contains Terraform scripts for AWS resource creation.  
- **ansible/** → Contains inventory and playbook for configuring web server.  
- **.gitignore** → Excludes sensitive files like SSH keys and Terraform state files.  

---

## **Setup & Usage**

### **1. Prerequisites**

- AWS account with programmatic access
- Terraform installed
- Ansible installed on control node
- Git (optional, if you want to clone repo)

---

### **2. Steps to Deploy**

1. **Provision Infrastructure with Terraform**

```bash
cd terraform
terraform init
terraform plan
terraform apply
