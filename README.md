# 🚀 DevOps Lab — Infraestrutura AWS com Terraform

![Terraform](https://img.shields.io/badge/Terraform-7B42BC?style=for-the-badge&logo=terraform&logoColor=white)
![AWS](https://img.shields.io/badge/AWS-232F3E?style=for-the-badge&logo=amazonaws&logoColor=white)
![Nginx](https://img.shields.io/badge/Nginx-009639?style=for-the-badge&logo=nginx&logoColor=white)
![GitHub Actions](https://img.shields.io/badge/GitHub_Actions-2088FF?style=for-the-badge&logo=githubactions&logoColor=white)

## 📋 Descrição

Projeto de infraestrutura como código (IaC) provisionando um ambiente completo na AWS utilizando Terraform. O objetivo é demonstrar boas práticas de DevOps — desde a criação da rede até a exposição de um servidor web funcional.

## 🏗️ Arquitetura

```
Internet
    │
    ▼
Internet Gateway
    │
    ▼
VPC (10.0.0.0/16)
    │
    ▼
Subnet Pública (10.0.1.0/24)
    │
    ▼
Security Group (HTTP :80 | SSH :22)
    │
    ▼
EC2 t3.micro + Nginx
```

## 🛠️ Tecnologias

| Ferramenta | Uso |
|---|---|
| Terraform | Provisionamento da infraestrutura (IaC) |
| AWS VPC | Rede isolada com subnet pública |
| AWS EC2 | Servidor virtual t3.micro (Free Tier) |
| AWS Security Group | Controle de acesso e firewall |
| Nginx | Servidor web provisionado via user_data |
| GitHub Actions | Pipeline CI/CD para validação do Terraform |

## 📁 Estrutura do Projeto

```
devops-lab-terraform/
└── terraform/
    ├── provider.tf   # Configuração do provider AWS
    ├── variables.tf  # Variáveis reutilizáveis
    ├── main.tf       # Recursos da infraestrutura
    └── outputs.tf    # Outputs após o apply
```

## 🚀 Como Usar

### Pré-requisitos

- [Terraform](https://developer.hashicorp.com/terraform/install) instalado
- [AWS CLI](https://aws.amazon.com/cli/) configurado
- Conta AWS ativa

### Configurar credenciais

```bash
aws configure
```

### Executar

```bash
terraform init
terraform plan
terraform apply
```

### Destruir

```bash
terraform destroy
```

## ⚠️ Observações

- Utiliza instância **t3.micro** elegível ao Free Tier AWS
- Sempre execute `terraform destroy` após os testes para evitar cobranças
- Região padrão: **us-east-1**