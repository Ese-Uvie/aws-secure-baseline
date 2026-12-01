# aws-secure-baseline

Terraform for the security basics I think every AWS account should have.

Just the S3 account-level public access block so far.

## Run

```
terraform init
terraform plan
```

## To do

- CloudTrail (all regions, logs to a locked-down bucket)
- GuardDuty
- AWS Config + a few rules
- IAM password policy
- write up which risk each control covers
