# Terraform & Docker: Secure Web Application (Option 1)

## Overview
This project uses Terraform and the Docker provider to deploy a two-container web application consisting of an **Nginx** reverse proxy and a private **Flask** backend connected via a custom Docker bridge network (`secure-web-net`).

- **Flask (`flask-app`)**: Exposes `/` and `/health` on internal port `5000` (not published to the host).
- **Nginx (`nginx-proxy`)**: Bind-mounts `nginx/default.conf`, exposes `127.0.0.1:8080`, and forwards requests to `http://flask-app:5000` by container name.

## Deploy
```bash
terraform init
terraform fmt
terraform validate
terraform plan
terraform apply
```

## Verify
```bash
docker ps
docker network inspect secure-web-net
curl http://localhost:8080/
curl http://localhost:8080/health
terraform plan
```

## Destroy
```bash
terraform destroy
```
