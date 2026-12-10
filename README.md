# Terraform to OpenTofu: Hands-on AWS Practice

![Terraform](https://img.shields.io/badge/Terraform-844FBA?logo=terraform&logoColor=white)
![OpenTofu](https://img.shields.io/badge/OpenTofu-FFDA18?logo=opentofu&logoColor=black)
![AWS](https://img.shields.io/badge/AWS-232F3E)

A 12-day, hands-on Infrastructure as Code journey on AWS, from a first configuration file to migrating to OpenTofu.

## Learning roadmap

| Day | Topic | Folder |
|-----|-------|--------|
| 01 | Basic configuration files | [`Day-01-basic config-files`](./Day-01-basic%20config-files) |
| 02 | All configuration files | [`Day-2-all-configuration-files`](./Day-2-all-configuration-files) |
| 03 | State file | [`Day-3-Statefile`](./Day-3-Statefile) |
| 04 | S3 remote state backend | [`Day-4-state-backend`](./Day-4-state-backend) |
| 05 | Custom network creation | [`Day-5-custom-nw-creation`](./Day-5-custom-nw-creation) |
| 05 | Lifecycle rules | [`Day-5-lifecycle-rules`](./Day-5-lifecycle-rules) |
| 05 | Resource targeting | [`Day-5-target-resources`](./Day-5-target-resources) |
| 06 | Terraform modules | [`Day-6-terraform-module`](./Day-6-terraform-module) |
| 06 | EC2 modules | [`Day-6-ec2-modules`](./Day-6-ec2-modules) |
| 06 | Module calling | [`Day-6-module-calling`](./Day-6-module-calling) |
| 07 | Dependencies | [`Day-7-Dependecy-block`](./Day-7-Dependecy-block) |
| 07 | Root and child modules | [`Day-7-root-child-module`](./Day-7-root-child-module) |
| 08 | Provisioners | [`Day-8-Provisioners`](./Day-8-Provisioners) |
| 09 | Workspaces | [`Day-9-Terraform-workspace`](./Day-9-Terraform-workspace) |
| 09 | Import | [`Day-9-terraform-import`](./Day-9-terraform-import) |
| 09 | AWS Lambda | [`Day-9-lambda-practice`](./Day-9-lambda-practice) |
| 09 | Scheduled Lambda trigger | [`Day-9-lambda-schedule-trigger`](./Day-9-lambda-schedule-trigger) |
| 10 | Data sources | [`day-10-datasource`](./day-10-datasource) |
| 10 | Locals | [`Day-10-locals`](./Day-10-locals) |
| 10 | EC2 user data | [`Day-10-userdata`](./Day-10-userdata) |
| 10 | Provider aliases and profiles | [`Day-10-alias-providers-profile`](./Day-10-alias-providers-profile) |
| 11 | Variable validation and conditionals | [`Day-11-count-condition`](./Day-11-count-condition) |
| 11 | count and for_each | [`Day-11-count-foreach`](./Day-11-count-foreach) |
| 11 | Dynamic security group rules | [`Day-11-Dynamic-SG-rules`](./Day-11-Dynamic-SG-rules) |
| 12 | EC2 deployment with OpenTofu | [`Day-12-OpenTofu`](./Day-12-OpenTofu) |
| 12 | Terraform to OpenTofu migration | [`Day-12-migrate-terraform-opentofu`](./Day-12-migrate-terraform-opentofu) |

## Getting started

**Prerequisites:** an AWS account, AWS CLI configured (`aws configure`), and Terraform or OpenTofu installed.

```bash
git clone https://github.com/Deepak09-design/terraform-practice.git
cd terraform-practice/Day-3-Statefile   # pick any folder

terraform init
terraform plan
terraform apply
terraform destroy   # clean up to avoid AWS charges
```

For OpenTofu, use `tofu` in place of `terraform`.

> **Note:** Review each folder before applying. Some examples may need your own values, such as bucket names, AMI IDs, region or profile. Never commit state files or access keys.

## What's next

- Kubernetes
- CI/CD with GitHub Actions

## Author

**Deepak Gouda**
GitHub: [@Deepak09-design](https://github.com/Deepak09-design) · Email: deepakgouda900@gmail.com
