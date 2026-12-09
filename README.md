# RFQ Auction Bidding System

Full-stack Request for Quotation (RFQ) and live auction bidding platform with automated AWS infrastructure provisioning (Terraform) and configuration management (Ansible + standalone Puppet).

## Tech Stack

- **Frontend:** React 19, Vite, React Router, Axios, Socket.IO Client
- **Backend:** Node.js, Express 5, Mongoose (MongoDB), Socket.IO, JWT Auth
- **Containers:** Docker & Docker Compose
- **Infrastructure as Code:** Terraform (AWS EC2, Security Group, Key Pair)
- **Configuration Management:** Ansible + Standalone Puppet (`puppet apply`)

## Project Structure

```text
.
├── ansible/
│   ├── ansible.cfg
│   ├── inventory.ini
│   ├── playbook.yml
│   └── puppet/
│       └── manifests/
│           └── site.pp
├── backend/
│   ├── server.js
│   ├── package.json
│   ├── Dockerfile
│   └── src/
├── frontend/
│   ├── package.json
│   ├── Dockerfile
│   ├── nginx.conf
│   └── src/
├── terraform/
│   ├── main.tf
│   ├── provider.tf
│   ├── variables.tf
│   └── outputs.tf
├── docker-compose.yml
└── .env.example
```

## Local Development Setup

### 1. Environment Variables

Copy `.env.example` to `.env` (and `backend/.env` when running the backend directly) and update the values:

```env
PORT=5000
NODE_ENV=development
MONGODB_URI=mongodb://127.0.0.1:27017/rfq
JWT_SECRET=your_jwt_secret_key_here
JWT_EXPIRES_IN=7d

VITE_API_URL=http://localhost:5000/api
VITE_SOCKET_URL=http://localhost:5000
```

### 2. Backend

```bash
cd backend
npm install
npm start
```

Runs on `http://localhost:5000`.

### 3. Frontend

```bash
cd frontend
npm install
npm run dev
```

Runs on `http://localhost:5173`.

## Docker Compose

```bash
docker compose up --build -d
```

- **Backend API:** `http://localhost:5000`
- **Frontend:** `http://localhost:80` / `http://localhost:3000`

## Infrastructure Provisioning (Terraform)

Create `terraform/terraform.tfvars` (gitignored):

```hcl
aws_region       = "ap-south-1"
aws_access_key   = "<YOUR_AWS_ACCESS_KEY>"
aws_secret_key   = "<YOUR_AWS_SECRET_KEY>"
allowed_ssh_cidr = "<YOUR_PUBLIC_IP>/32"
public_key_path  = "~/.ssh/rfq-terraform-key.pub"
```

Initialize and apply:

```bash
cd terraform
terraform init
terraform apply
```

## Server Configuration (Ansible + Standalone Puppet)

Update `ansible/inventory.ini` with your EC2 public IP and SSH key path, then run:

```bash
cd ansible
ansible-playbook -i inventory.ini playbook.yml
```

The playbook installs Ruby and standalone Puppet on the EC2 instance, executes `puppet apply` using `ansible/puppet/manifests/site.pp` (installing `git`, `docker`, `curl`, enabling the `docker` service, and setting up `/opt/rfq-auction-system`), installs Docker Compose v2, and clones the repository.
