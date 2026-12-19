# E-Commerce Microservices Application

A full-stack e-commerce application built with a React frontend and four Node.js backend microservices. The services are containerized with Docker and deployed to AWS EC2 using Terraform and Docker Compose.

## Architecture

```text
Browser
  |
  | HTTP :80
  v
AWS EC2 (Ubuntu)
  |
  +-- Nginx / React Frontend
  |     +-- /api/auth/*      -> User Service :3001
  |     +-- /api/users/*     -> User Service :3001
  |     +-- /api/products/* -> Product Service :3002
  |     +-- /api/categories/* -> Product Service :3002
  |     +-- /api/cart/*      -> Cart Service :3003
  |     +-- /api/orders/*    -> Order Service :3004
  |     +-- /api/payments/*  -> Order Service :3004
  |
  +-- MongoDB :27017 (internal Docker network)
```

## Services

| Component | Technology | Port |
|---|---|---:|
| Frontend | React, Nginx | 80 |
| User Service | Node.js / Express | 3001 |
| Product Service | Node.js / Express | 3002 |
| Cart Service | Node.js / Express | 3003 |
| Order Service | Node.js / Express | 3004 |
| Database | MongoDB 7 | 27017 (internal) |

## Technology Stack

- React
- Node.js and Express
- MongoDB
- Docker and Docker Compose
- Docker Hub
- Terraform
- AWS EC2, VPC, and Security Groups
- Nginx

## Repository Structure

```text
E-CommerceStore/
├── backend/
│   ├── user-service/
│   ├── product-service/
│   ├── cart-service/
│   └── order-service/
├── frontend/
│   ├── src/
│   ├── Dockerfile
│   └── nginx.conf
├── terraform/
│   ├── main.tf
│   ├── variables.tf
│   ├── outputs.tf
│   └── userdata.sh
├── screenshots/
├── docker-compose.yml
├── README.md
└── .gitignore
```

## Run Locally with Docker Compose

### Prerequisites
- Docker Desktop or Docker Engine
- Docker Compose v2

From the repository root:

```bash
docker compose up -d --build
```

Check running containers:

```bash
docker compose ps
# or
docker ps
```

Frontend URL (local): http://localhost:8080

View logs:

```bash
docker compose logs --tail=50
docker logs --tail 30 ecommerce-user-service
docker logs --tail 30 ecommerce-product-service
docker logs --tail 30 ecommerce-cart-service
docker logs --tail 30 ecommerce-order-service
```

Stop the stack:

```bash
docker compose down
```

To stop the stack and remove its named MongoDB volume (this deletes local DB data):

```bash
docker compose down -v
```

## Docker Hub Images

Images are published under the Docker Hub account `gaurydocker`:

| Service | Image |
|---|---|
| User | `gaurydocker/ecommerce-user-service:1.0` |
| Product | `gaurydocker/ecommerce-product-service:1.0` |
| Cart | `gaurydocker/ecommerce-cart-service:1.0` |
| Order | `gaurydocker/ecommerce-order-service:1.0` |
| Frontend | `gaurydocker/ecommerce-frontend:1.0` |

Docker Hub: https://hub.docker.com/u/gaurydocker

## AWS Deployment with Terraform

Terraform configuration is located in `terraform/`. It provisions the AWS EC2 deployment resources and uses the user-data script to install Docker and launch the application stack.

Configure AWS credentials before running Terraform (for example, with `aws configure`).

From PowerShell:

```powershell
cd terraform
terraform init
terraform fmt
terraform validate
terraform plan
terraform apply
```

Review the plan and confirm with `yes` when prompted.

View Terraform outputs:

```powershell
terraform output
```

Destroy the Terraform-managed infrastructure only when you intend to remove the deployment:

```powershell
terraform destroy
```

### Deployed application

- AWS Region: `ap-south-1` (Mumbai)
- EC2 instance type: `t2.micro`
- Frontend: http://13.235.104.216

## API / Frontend Verification

Products endpoint:

```powershell
curl.exe -L http://13.235.104.216/api/products
```

Categories endpoint:

```powershell
curl.exe -L http://13.235.104.216/api/categories
```

The API endpoints have responded successfully during testing. The returned product list was empty at the time of the test; products must be present in the Product Service database to populate the frontend listing.

## Screenshots

Store project evidence in the `screenshots/` directory, for example:
- Docker containers running
- Docker Hub images
- Terraform plan/validation
- EC2 instance status
- Frontend in browser
- API response

## Security Notes

- Do not commit AWS credentials, private SSH keys (`.pem` / `.ppk`), Terraform state files, or secrets.
- Keep `terraform.tfvars` out of Git if it contains sensitive values.
- Restrict SSH ingress on port 22 to your trusted IP address.
- Keep backend ports private; expose the frontend through port 80 (and HTTPS in a production setup).
- This project is intended as a learning/assessment deployment; apply production security and HTTPS controls before real-world use.
