# DevOps Lab - Notes API

End-to-end CI/CD and Infrastructure as Code (IaC) pipeline built from scratch.

## Tech Stack
- App & Testing: Python Flask, Pytest
- Containerization: Docker, Docker Hub (sivaram2007/notes-app:latest)
- CI/CD: GitHub Actions (automated test, build & push on main)
- IaC: Terraform (Docker provider, runs on port 5001)

## Run with Docker
docker run -p 5000:5000 sivaram2007/notes-app:latest

## Run with Terraform
cd terraform
terraform init
terraform apply -auto-approve

Endpoints: / and /notes on http://localhost:5001
