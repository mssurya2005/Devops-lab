# Organized EC2 Terraform project

This folder is a clean starting point for importing the existing EC2 instance. It uses local Terraform state by default and the standard AWS credential chain; do not put AWS keys in Terraform files.

## Files

- `versions.tf`: Terraform and AWS provider requirements.
- `provider.tf`: AWS provider region.
- `variables.tf`: project inputs.
- `ec2.tf`: EC2 resource to manage after import.
- `outputs.tf`: imported instance outputs.
- `terraform.tfvars.example`: non-secret input template.
- `.gitignore`: excludes local state, credentials files, provider cache, and plans.

## Import the existing instance

1. Configure AWS credentials with an AWS CLI profile or environment variables. Confirm the credentials can access the instance in `us-west-2`.
2. Copy `terraform.tfvars.example` to `terraform.tfvars` and set the instance's actual AMI ID and instance type. Keep `terraform.tfvars` local; it is ignored by Git.
3. From this folder, initialize Terraform:

   ```powershell
   terraform init
   ```

4. Import the instance:

   ```powershell
   terraform import -var-file=terraform.tfvars aws_instance.existing i-0b426e66598ed9c52
   ```

5. Inspect the imported settings and reconcile the configuration before applying:

   ```powershell
   terraform state show aws_instance.existing
   terraform plan -var-file=terraform.tfvars
   ```

The resource has `prevent_destroy` enabled. Do not apply a plan that changes or replaces the instance unexpectedly. Add the instance's other managed settings to `ec2.tf` before applying.

## Remote state

This project intentionally has no S3 backend configured, so it avoids the missing-backend-bucket error. If you later use an S3 backend, create a dedicated state bucket first, then configure the backend and run `terraform init -migrate-state` to migrate local state.

# remote2
# helo there
