# terragrunt-multi-env

Dev and staging environments built from one shared Terraform module, wired together with Terragrunt. Each environment is a small `terragrunt.hcl` that sets its own inputs; no code is copied.

```
modules/app/        shared Terraform module (nginx container)
live/terragrunt.hcl root config (provider)
live/dev/           dev inputs: port 8081
live/staging/       staging inputs: port 8082
```

## Use it
Needs Docker, Terraform and Terragrunt.

```bash
cd live/dev
terragrunt apply        # nginx on http://localhost:8081

cd ../staging
terragrunt apply        # nginx on http://localhost:8082

terragrunt destroy      # run in each folder to clean up
```
