# CI/CD Pipeline Integration: Terraform & Docker

## Overview
This project integrates **GitHub Actions**, **Terraform**, and **Docker** into an automated CI/CD pipeline. On every push to `main` (or manual trigger via `workflow_dispatch`), GitHub Actions builds a private **Flask** backend container and an **Nginx** reverse proxy container connected via a custom Docker bridge network (`secure-web-net`), deploys them with Terraform, verifies live HTTP endpoints, checks idempotency, and cleans up.

## Automated CI/CD Workflow (`.github/workflows/ci-cd.yml`)
1. Checks out the repository and installs Terraform on the `ubuntu-latest` runner.
2. Runs `terraform init`, `terraform validate`, and `terraform apply -auto-approve`.
3. Verifies running containers (`docker ps`) and tests `http://localhost:8080/` and `http://localhost:8080/health` with `curl`.
4. Confirms idempotency with `terraform plan -detailed-exitcode` and destroys resources with `terraform destroy -auto-approve`.

## Local Deploy & Test
```bash
terraform init
terraform apply
docker ps
curl http://localhost:8080/
curl http://localhost:8080/health
terraform destroy
```
