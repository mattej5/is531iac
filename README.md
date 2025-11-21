# Terraform IaC Starter (AWS)

Infrastructure-as-code scaffold for an AWS-based stack with a React frontend (S3 + CloudFront) and a .NET backend (ECS Fargate-ready). Remote state is expected in S3 with DynamoDB locking. CI is wired with GitHub Actions for fmt/validate.

## Layout
- `main.tf`, `variables.tf`, `outputs.tf` - root stack composition
- `modules/network` - VPC with public/private subnets, NAT, routing
- `modules/frontend` - S3 + CloudFront static site with OAI
- `modules/backend` - ECR + ECS cluster; optional Fargate service behind ALB when enabled
- `envs/<env>/backend.hcl` - backend config for remote state (S3 + DynamoDB)
- `envs/<env>/terraform.tfvars` - per-environment inputs
- `.github/workflows/terraform.yml` - CI for fmt/validate (no remote state)

## Prereqs
- Terraform >= 1.6
- AWS IAM credentials with rights to create network/ECS/CloudFront resources
- S3 bucket and DynamoDB table created up-front for state (see below)

## Quick start
1) Copy the dev env as a starting point:
```bash
cp -r envs/dev envs/staging
```

2) Fill in `envs/dev/backend.hcl` with your real S3 bucket + DynamoDB table:
```hcl
bucket         = "my-tf-state-bucket"
key            = "dev/terraform.tfstate"
dynamodb_table = "my-tf-locks"
region         = "us-east-1"
```

3) Update `envs/dev/terraform.tfvars` with names/regions, optional frontend domain/cert, and (later) backend image details.

4) Initialize + validate (no remote state needed for validate):
```bash
terraform init -backend-config=envs/dev/backend.hcl
terraform fmt
terraform validate
```

5) Plan/apply:
```bash
terraform plan -var-file=envs/dev/terraform.tfvars
terraform apply -var-file=envs/dev/terraform.tfvars
```

## Frontend usage
- Build your React app, then sync the build output to the S3 bucket from `frontend_bucket` output (e.g., `aws s3 sync build/ s3://<bucket-name>`).
- Use the CloudFront domain from `frontend_distribution_domain` (or your custom domain if you set `frontend_domain_name` and an ACM cert in us-east-1).

## Backend usage
- An ECR repository is always created for your .NET API image.
- The ECS service/ALB are created only when `enable_backend_service=true` and `backend_container_image` is set (in your `terraform.tfvars`). Once you have an image (push to the created ECR or reference an existing image), flip the flag, set the image, and re-run plan/apply.

## Create remote state primitives
If you need to create the S3 bucket and DynamoDB table manually:
```bash
aws s3api create-bucket --bucket my-tf-state-bucket --region us-east-1 --create-bucket-configuration LocationConstraint=us-east-1
aws dynamodb create-table --table-name my-tf-locks --attribute-definitions AttributeName=LockID,AttributeType=S --key-schema AttributeName=LockID,KeyType=HASH --billing-mode PAY_PER_REQUEST
```

## CI notes
GitHub Actions runs `terraform fmt` and `terraform validate` with `-backend=false` to avoid needing the remote backend during CI. Adjust the workflow to plan/apply when you are ready to connect it to AWS credentials/secrets.
