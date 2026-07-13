# Azure Terraform Lab
## Overview
This project demonstrates provisioning Azure infrastructure using Terraform.
The environment includes networking, security controls, and a Windows Server virtual machine deployed entirely through Infrastructure as Code (IaC).
## Technologies Used
- Microsoft Azure
- Terraform
- Azure CLI
- Windows Server 2022
## Resources Deployed
- Resource Group
- Virtual Network
- Subnet
- Network Security Group
- Public IP
- Network Interface
- Windows Server 2022 VM
## Deployment Workflow
````
terraform init
terraform validate
terraform plan
terraform apply
````

## Challenges Encountered

### Azure Policy Restriction

Initial deployment failed because the Azure for Students subscription restricted deployment regions. The solution was to deploy resources in Central US.

### VM SKU Availability

The initial Standard_B2s VM deployment failed due to regional capacity restrictions. The deployment was successfully completed using Standard_D2s_v3.

### Remote Desktop Connectivity

Remote Desktop access required validating NSG configuration and confirming networking resources were correctly associated.

## Skills Demonstrated
- Infrastructure as Code (IaC)
- Terraform
- Azure Networking
- Cloud Infrastructure Deployment
- Windows Server Administration
- Azure Troubleshooting

## Azure Monitoring Implementation

Implemented Azure Monitor integration using Terraform.

### Components Added
- Azure Monitor Agent
- Log Analytics Workspace
- Data Collection Rule (DCR)
- VM Data Collection Rule Association

### Collected Metrics
- Processor utilization
- Available memory

### Monitoring Architecture

Windows Server VM &rarr; Azure Monitor Agent &rarr; Data Collection Rule &rarr; Log Analytics Workspace

## Screenshots

#### Virtual Machine Overview

![VM Overview](/screenshots/overview1.png)
![VM Overview](/screenshots/overview2.png)
---
#### Resource Group
![Resource Group Screenshot](/screenshots/RG.png)
---
#### Network Security Group
![nsg Screenshot](/screenshots/nsg.png)
---
#### Subnet
![subnet Screenshot](/screenshots/subnet.png)
---
#### Virtual Network
![vnet Screenshot](/screenshots/vnet.png)

### Data Collection Rule
![dcr Screenshot](/screenshots/DCR.png)
