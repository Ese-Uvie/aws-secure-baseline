# aws-secure-baseline

Terraform for the security basics I think every AWS account should have.

Just the S3 account-level public access block so far.


## Control

Control / File / Risk it Addressess

Account-wide s3 public access block / main.tf / Data exposed through a public bucker

Multi-region Cloudtrail with log file validation / 'cloudtrail.tf' / activity that cant be traced 

locked-down log bucket (encrypted, versioned, tls only, variable only by this trail) / cloudtrail.tf / attacker deleting or editing files

# #  Account Setup

- root credential sare centrallty managed (there is no root password)

- day-to-day access uses an MFA-protected identity

- zero-spend budget alert

- CLI uses short-lived credentials from 'aws login', no long lived access keys


## Run

```
terraform init
terraform plan
terraform apply
```

## To do

[x] CloudTrail (all regions, logs to a locked-down bucket)
- GuardDuty
- AWS Config + a few rules
- IAM password policy
- write up which risk each control covers