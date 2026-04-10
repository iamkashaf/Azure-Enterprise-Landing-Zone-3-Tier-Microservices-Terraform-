# 🚀 Azure Enterprise Landing Zone – 3-Tier Microservices (Terraform + AKS)

---

## 📌 Project Overview

This project demonstrates a **production-style Azure Landing Zone** using:

* **Terraform (Infrastructure as Code)**
* **Hub-Spoke Architecture**
* **AKS (Azure Kubernetes Service)**
* **Private SQL Database**
* **Secure Networking (NSG + Private Endpoint + Bastion)**


---

## 🏗️ Architecture

```
Internet
   ↓
AKS (Frontend + Backend)
   ↓
Private Endpoint
   ↓
Azure SQL Database

Admin Access:
User → Bastion → Private Network
```

---

## ⚙️ Tech Stack

* Terraform
* Azure (VNet, AKS, SQL, Bastion)
* Azure CNI Networking
* Private Endpoint
* Managed Identity (AKS)
* NSG (Network Security Groups)

---

## 📁 Project Structure

```
Azure-Landing-Zone/
│
├── modules/
│   ├── aks/
│   ├── azurerm_mssql/
│   ├── azurerm_vnet/
│   ├── azurerm_nsg/
│   ├── azurerm_bastion/
│   ├── azurerm_resource_group/
│   └── azurerm_vnet_peering/
│
├── environments/
│   ├── dev/
│   └── prod/
│
└── README.md
```

---

## 🔑 Key Features

* ✔ Hub-Spoke network topology
* ✔ Separate DEV & PROD environments
* ✔ AKS cluster deployed in private subnet
* ✔ SQL secured via Private Endpoint (no public access)
* ✔ Bastion for secure admin access
* ✔ Dynamic NSG rules
* ✔ Modular Terraform design
* ✔ Tagging strategy implemented

---

## 🧱 Prerequisites

* Azure Subscription
* Terraform >= 1.3
* Azure CLI (`az login`)
* Required permissions (Owner / Contributor)

---

## 🔐 Authentication

```bash
az login
az account set --subscription "<your-subscription-id>"
```

---

## 🚀 Deployment Steps (PROD)

### 1️⃣ Navigate to Environment

```bash
cd environments/prod
```

---

### 2️⃣ Initialize Terraform

```bash
terraform init -reconfigure
```

---

### 3️⃣ Validate Configuration

```bash
terraform validate
```

---

### 4️⃣ Plan Deployment

```bash
terraform plan
```

---

### 5️⃣ Apply Infrastructure

```bash
terraform apply
```

---

## 🌐 Networking Design

### Hub VNet

* Azure Bastion Subnet

### Spoke VNet

* Frontend Subnet
* Backend Subnet (AKS)
* Database Subnet (Private Endpoint)

---

## 🔐 Security Design

* No public IPs (except Bastion)
* SQL public access disabled
* Private Endpoint for DB access
* NSG rules for controlled communication
* AKS uses Managed Identity


---

## ⭐ Future Enhancements

* CI/CD pipeline (Azure DevOps / GitHub Actions)
* Key Vault integration
* AKS Ingress Controller (NGINX)
* Monitoring (Log Analytics + Alerts)
* Autoscaling improvements

---

## 🎯 Conclusion

This project demonstrates:

* Real-world Azure architecture
* Secure networking design
* Infrastructure automation using Terraform
* AKS-based microservices deployment


---

## 👨‍💻 Author

**Kashaf Salman Khan**

---
📌 Note

Production environments may include additional governance, monitoring, and security controls.