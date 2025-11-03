# DevOps Task 3 — Terraform + Docker (nginx)

This project uses Terraform to pull nginx:latest and create a Docker container devops_task3_nginx.
Host port 8081 -> container port 80.

How to run:
1. Ensure Docker Desktop is running.
2. terraform init
3. terraform plan -out=tfplan
4. terraform apply "tfplan"
5. Open http://localhost:8081 to verify.

Cleanup:
terraform destroy -auto-approve
