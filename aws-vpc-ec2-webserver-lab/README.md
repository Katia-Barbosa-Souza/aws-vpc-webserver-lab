# AWS VPC + EC2 Web Server Lab ☁️

## 📝 Sobre o Projeto

Este projeto foi desenvolvido como parte do treinamento **AWS Technical Essentials** realizado na **Escola da Nuvem**.

O objetivo foi projetar e implementar uma arquitetura de rede personalizada utilizando **Amazon VPC**, além de realizar o provisionamento automatizado de um **servidor web em uma instância EC2**.

---

## 🏗️ Arquitetura e Componentes

Diferente de um lançamento padrão, este laboratório focou na criação de um ambiente segregado e seguro. A infraestrutura contém:

- **Networking:** VPC personalizada com divisão de sub-redes públicas (para o servidor web) e privadas (para camadas de dados), utilizando Internet Gateway para saída de tráfego.
- **Conectividade:** NAT Gateway e tabelas de rotas configuradas para permitir que recursos em áreas privadas acessem a internet de forma segura.
- **Computação:** Instância Amazon EC2 executando Linux.
- **Segurança:** Security Groups configurados seguindo o princípio do menor privilégio.

---

## 📊 Diagrama da Arquitetura

![Arquitetura](architecture/architecture-diagram.png)

---

## 🛠️ Configuração de Rede e Segurança

### Sub-redes (Segregação de Tráfego)

A rede foi planejada para permitir escalabilidade e alta disponibilidade:

- `Public Subnet 1` → `10.0.0.0/24`
- `Private Subnet 1` → `10.0.1.0/24`
- `Public Subnet 2` → `10.0.2.0/24`
- `Private Subnet 2` → `10.0.3.0/24`

### Firewall (Security Groups)

As regras de entrada (**Inbound Rules**) foram ajustadas para permitir apenas o necessário:

- **Protocolo:** TCP  
- **Porta:** 80 (HTTP)  
- **Origem:** `0.0.0.0/0` (Permite acesso público ao servidor web)

---

## 🚀 Automação e Provisionamento

Para garantir rapidez e evitar erros manuais, utilizei a funcionalidade de **User Data** da AWS.

Ao lançar a instância, o script abaixo é executado automaticamente, realizando a instalação do Apache, PHP e dependências.

# User Data Script
```
#!/bin/bash
dnf install -y httpd mariadb105 php php-mysqlnd unzip
wget https://aws-tc-largeobjects.s3.us-west-2.amazonaws.com/CUR-TF-100-RESTRT-1/267-lab-NF-build-vpc-web-server/s3/lab-app.zip
unzip lab-app.zip -d /var/www/html/
chown -R apache:apache /var/www/html/
systemctl enable httpd
systemctl start httpd
```

### Instalação do servidor web e dependências
* dnf install -y httpd mariadb105 php php-mysqlnd unzip

### Download da aplicação do laboratório
* wget https://aws-tc-largeobjects.s3.us-west-2.amazonaws.com/CUR-TF-100-RESTRT-1/267-lab-NF-build-vpc-web-server/s3/lab-app.zip

### Configuração do diretório web e permissões
* unzip lab-app.zip -d /var/www/html/
chown -R apache:apache /var/www/html/

### Inicialização dos serviços
* systemctl enable httpd
* systemctl start httpd

## Automação
A instância EC2 foi configurada utilizando um User Data Script, responsável por:

* instalar o Apache
* instalar PHP
* instalar cliente MariaDB
* baixar arquivos do laboratório
* configurar permissões do servidor web
* iniciar o serviço Apache

## Capturas de Tela

### VPC
![VPC](picture/vpc.png)

### Sub-redes
![Subnets](picture/subnets.png)

### Tabelas de Rotas
![Route Tables](picture/route-tables.png)

### Security Group
![Security Group](picture/security-group.png)

### Instância EC2
![EC2](picture/ec2-instance.png)

### Servidor Web em Execução
![Web Server](picture/web-server.png)

### Teste de Carga da CPU
![CPU](picture/cpu-load.png)

---
## ⚙️ Tecnologias Utilizadas

- **Cloud:** Amazon Web Services (VPC, EC2)

- **Networking:**  
  VPC, Subnets, Route Tables, Internet Gateway, NAT Gateway

- **Web Server:**  
  Apache (httpd)

- **Linguagens:**  
  Bash Script, PHP

- **Sistema Operacional:**  
  Linux (Amazon Linux 2023)

---

### 👩‍💻 Desenvolvido por:
**Katia Barbosa** [LinkedIn](https://www.linkedin.com/in/katiabarbosasouza/) 

*Projeto desenvolvido durante o programa **Escola da Nuvem***