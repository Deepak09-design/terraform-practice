<div align="center">

<img src="https://capsule-render.vercel.app/api?type=waving&color=gradient&customColorList=6,12,24&height=230&section=header&text=Terraform%20Practice&fontSize=60&fontColor=ffffff&animation=fadeIn&fontAlignY=36&desc=From%20Terraform%20to%20OpenTofu&descSize=26&descAlignY=58" width="100%" alt="Terraform Practice banner">

<a href="https://github.com/Deepak09-design/terraform-practice">
  <img src="https://readme-typing-svg.demolab.com?font=JetBrains+Mono&weight=600&size=22&pause=1200&color=B58CF0&center=true&vCenter=true&width=760&height=50&lines=12+Days+of+Infrastructure+as+Code+on+AWS;Remote+State+%7C+Modules+%7C+Workspaces+%7C+Lambda;Custom+VPC+Networking+from+Scratch;Serverless+with+EventBridge+Scheduler;Migrated+from+Terraform+to+OpenTofu" alt="Typing animation">
</a>

<br><br>

![Terraform](https://img.shields.io/badge/Terraform-7B42BC?style=for-the-badge&logo=terraform&logoColor=white)
![OpenTofu](https://img.shields.io/badge/OpenTofu-FFDA18?style=for-the-badge&logoColor=black)
![AWS](https://img.shields.io/badge/AWS-232F3E?style=for-the-badge&logo=amazonaws&logoColor=white)
![Python](https://img.shields.io/badge/Python-3776AB?style=for-the-badge&logo=python&logoColor=white)
![Shell](https://img.shields.io/badge/Shell-4EAA25?style=for-the-badge&logo=gnubash&logoColor=white)

![Last Commit](https://img.shields.io/github/last-commit/Deepak09-design/terraform-practice?style=flat-square&color=7B42BC&label=last%20commit)
![Commits](https://img.shields.io/github/commit-activity/t/Deepak09-design/terraform-practice?style=flat-square&color=FFDA18&label=total%20commits)
![Stars](https://img.shields.io/github/stars/Deepak09-design/terraform-practice?style=flat-square&color=B58CF0)
![Forks](https://img.shields.io/github/forks/Deepak09-design/terraform-practice?style=flat-square&color=232F3E)
![Repo Size](https://img.shields.io/github/repo-size/Deepak09-design/terraform-practice?style=flat-square&color=4EAA25)

**[Overview](#-overview) · [Highlights](#-highlights) · [Learning Path](#-learning-path) · [Architecture](#-architecture) · [OpenTofu](#-terraform-to-opentofu) · [Get Started](#-getting-started) · [Roadmap](#-roadmap)**

</div>

---

## 📌 Overview

A day-by-day practice log where I learned **Infrastructure as Code** by building real AWS resources: VPC networking, EC2, S3, IAM, Lambda and EventBridge Scheduler. It starts with one VPC resource on Day 1 and ends with moving the same workflow from **Terraform** to **OpenTofu**.

Every `Day-XX` folder is self-contained, so you can `cd` into one and run it on its own.

<div align="center">

| 12 | 27+ | 25+ | 3 |
|:---:|:---:|:---:|:---:|
| **Days of practice** | **Commits** | **Exercise folders** | **Languages** (HCL, Python, Shell) |

</div>

## ✨ Highlights

- 🔐 **Remote state on S3** with encryption and S3-native locking (`use_lockfile`), no DynamoDB table needed
- 🌐 **Custom AWS network from scratch:** VPC, subnet, internet gateway, route table, association and security group
- 🧩 **Reusable modules:** a registry module, a local EC2 module, and a root module wiring `network` and `compute` child modules
- ⚡ **Serverless:** a Python Lambda triggered on a `rate(5 minutes)` schedule by **EventBridge Scheduler**, with dedicated IAM roles
- 🌍 **Multi-region** setup using provider aliases (`us-east-1` and `us-west-2`)
- 🔁 **Dynamic infrastructure:** `count`, `for_each`, conditional resources, `for` expressions and input validation
- 🔄 **Terraform to OpenTofu migration** using `.tofu` files and a version compatibility block

## 🗺️ Learning Path

```mermaid
flowchart LR
    A[Config & Variables] --> B[State & S3 Backend]
    B --> C[Networking & Lifecycle]
    C --> D[Modules]
    D --> E[Provisioners]
    E --> F[Workspaces, Import, Lambda]
    F --> G[Locals, Data, Aliases]
    G --> H[count, for_each, Validation]
    H --> I[OpenTofu Migration]
```

Click a day group to expand it.

<details>
<summary><b>🟣 Days 01 to 03: Foundations</b></summary>
<br>

| Day | Topic | What I built | Folder |
|:---:|-------|--------------|--------|
| 01 | Basics | First `aws_vpc` resource and provider setup | `Day-01-basic config-files` |
| 02 | Configuration files | VPC and subnet driven by `variables.tf`, `output.tf` and `dev.tfvars` | `Day-2-all-configuration-files` |
| 03 | State file | EC2 instance used to study `terraform.tfstate` | `Day-3-Statefile` |

</details>

<details>
<summary><b>🟣 Days 04 to 05: State, networking and lifecycle</b></summary>
<br>

| Day | Topic | What I built | Folder |
|:---:|-------|--------------|--------|
| 04 | Remote backend | State stored in S3 (encrypted, native lockfile) | `Day-4-state-backend` |
| 05 | Custom network | VPC, subnet, IGW, route table and security group | `Day-5-custom-nw-creation` |
| 05 | Lifecycle rules | `create_before_destroy` on an EC2 instance | `Day-5-lifecycle-rules` |
| 05 | Targeting | `-target` applies on an EC2 instance and S3 bucket | `Day-5-target-resources` |

</details>

<details>
<summary><b>🟣 Days 06 to 07: Modules and dependencies</b></summary>
<br>

| Day | Topic | What I built | Folder |
|:---:|-------|--------------|--------|
| 06 | Registry module | S3 bucket from `terraform-aws-modules/s3-bucket` with versioning | `Day-6-terraform-module` |
| 06 | Local module | Reusable EC2 module with variables | `Day-6-ec2-modules` |
| 06 | Module calling | Calling the local module from another config | `Day-6-module-calling` |
| 07 | Dependencies | Explicit `depends_on` between a VPC and S3 bucket | `Day-7-Dependecy-block` |
| 07 | Root and child modules | `network` and `compute` modules passing `subnet_id` | `Day-7-root-child-module` |

</details>

<details>
<summary><b>🟣 Day 08: Provisioners</b></summary>
<br>

| Day | Topic | What I built | Folder |
|:---:|-------|--------------|--------|
| 08 | Provisioners | `file`, `remote-exec`, `local-exec` and a `null_resource` on an EC2 in a public VPC with key pair | `Day-8-Provisioners` |

</details>

<details>
<summary><b>🟣 Day 09: Workspaces, import and Lambda</b></summary>
<br>

| Day | Topic | What I built | Folder |
|:---:|-------|--------------|--------|
| 09 | Workspaces | Workspace-based environments for one config | `Day-9-Terraform-workspace` |
| 09 | Import | Bringing existing EC2 and S3 under Terraform | `Day-9-terraform-import` |
| 09 | Lambda | Python 3.12 Lambda with IAM role | `Day-9-lambda-practice` |
| 09 | Scheduled Lambda | EventBridge Scheduler (`rate(5 minutes)`) invoking Lambda | `Day-9-lambda-schedule-trigger` |

</details>

<details>
<summary><b>🟣 Day 10: Locals, aliases, user data and data sources</b></summary>
<br>

| Day | Topic | What I built | Folder |
|:---:|-------|--------------|--------|
| 10 | Locals | Shared values reused across an S3 bucket config | `Day-10-locals` |
| 10 | Provider aliases | Resources in `us-east-1` and `us-west-2` | `Day-10-alias-providers-profile` |
| 10 | User data | EC2 that installs and starts nginx on boot | `Day-10-userdata` |
| 10 | Data sources | Looking up an existing subnet and the latest Amazon Linux AMI | `day-10-datasource` |

</details>

<details>
<summary><b>🟣 Day 11: Count, for_each and validation</b></summary>
<br>

| Day | Topic | What I built | Folder |
|:---:|-------|--------------|--------|
| 11 | `count` vs `for_each` | dev and prod EC2 instances created from a list | `Day-11-count-foreach` |
| 11 | Conditions | Optional S3 bucket and region validation (`us-east-1`, `ap-south-1`) | `Day-11-count-condition` |
| 11 | Security group rules | Ingress rules from a port list and from different CIDR sources | `Day-11-Dynamic-SG-rules` |

</details>

<details open>
<summary><b>🟡 Day 12: OpenTofu</b></summary>
<br>

| Day | Topic | What I built | Folder |
|:---:|-------|--------------|--------|
| 12 | Migration | Existing Terraform project moved to OpenTofu | `Day-12-migrate-terraform-opentofu` |
| 12 | OpenTofu deploy | AWS EC2 instance with `.tofu` files and outputs | `Day-12-OpenTofu` |

</details>

## 🏗️ Architecture

<details>
<summary><b>Day 5: Custom network</b></summary>

```mermaid
flowchart LR
    Internet((Internet)) --> IGW[Internet Gateway]
    subgraph VPC["VPC 10.0.0.0/16"]
        IGW --> RT[Route Table 0.0.0.0/0]
        RT --> S[Subnet 10.0.0.0/24]
        SG[Security Group SSH / HTTP] -.-> S
    end
```

</details>

<details>
<summary><b>Day 7: Root and child modules</b></summary>

```mermaid
flowchart LR
    R[Root module] --> N[module.network<br/>VPC + Subnet]
    R --> C[module.compute<br/>EC2]
    N -- subnet_id --> C
```

</details>

<details>
<summary><b>Day 9: Scheduled serverless function</b></summary>

```mermaid
flowchart LR
    S[EventBridge Scheduler<br/>rate 5 minutes] -- assumes scheduler role --> L[AWS Lambda<br/>Python 3.12]
    L --> CW[CloudWatch Logs]
```

</details>

<details>
<summary><b>Day 4: Remote state</b></summary>

```mermaid
flowchart LR
    D[terraform apply] --> B[(S3 bucket<br/>dev/terraform.tfstate)]
    B -. native lockfile .-> D
```

</details>

## 🔄 Terraform to OpenTofu

OpenTofu reads the same HCL, so the migration is mostly about the tooling.

| | Terraform (`Day-12-migrate-terraform-opentofu`) | OpenTofu (`Day-12-OpenTofu`) |
|---|---|---|
| Config files | `main.tf` | `main.tofu`, `outputs.tofu`, `provider.tofu`, `versions.tofu` |
| CLI | `terraform init / plan / apply` | `tofu init / plan / apply` |
| Version pinning | `required_providers` (AWS `~> 6.0`) | `compatible_with { opentofu = ">= 1.12.0, < 2.0.0" }` |
| Outputs | n/a | `instance_id`, `public_ip`, `instance_type` |

## 🚀 Getting Started

### Prerequisites

- An AWS account with an IAM user or role that can create the resources in the exercise you run
- [AWS CLI](https://docs.aws.amazon.com/cli/latest/userguide/getting-started-install.html) configured with `aws configure`
- [Terraform](https://developer.hashicorp.com/terraform/install) for Days 1 to 11
- [OpenTofu](https://opentofu.org/docs/intro/install/) for Day 12

### Run an exercise

```bash
git clone https://github.com/Deepak09-design/terraform-practice.git
cd terraform-practice/Day-6-ec2-modules   # pick any day

terraform init
terraform plan
terraform apply
terraform destroy   # always clean up
```

OpenTofu (Day 12):

```bash
cd Day-12-OpenTofu
tofu init && tofu plan && tofu apply
tofu destroy
```

> [!WARNING]
> These exercises create real, billable AWS resources. Run `destroy` when you finish.

> [!NOTE]
> - Edit hard-coded values before running: S3 bucket names are globally unique, AMI IDs are region specific, and Day 8 expects an SSH public key at `~/.ssh/id_ed25519.pub`.
> - Day 4 needs the S3 state bucket to exist before `terraform init`.
> - Day 9 Lambda zip files are included, or recreate them from `lambda_function.py`.

## 🔒 Security Notes

These are learning exercises. Some security groups (Days 5 and 11) open ports such as SSH to `0.0.0.0/0` for convenience. In production, restrict CIDR ranges, never commit state files or keys, and use remote state with locking as practiced on Day 4.

## 🧰 Tech Stack

<div align="center">

**IaC:** Terraform · OpenTofu (HCL) &nbsp;|&nbsp; **Cloud:** AWS (EC2, VPC, S3, IAM, Lambda, EventBridge Scheduler) &nbsp;|&nbsp; **Scripting:** Python · Bash

</div>

## 🎯 Roadmap

- [x] Terraform fundamentals, state and remote backends
- [x] Modules, workspaces, import
- [x] Serverless with Lambda and EventBridge Scheduler
- [x] Terraform to OpenTofu migration
- [ ] CI/CD for infrastructure with GitHub Actions
- [ ] Kubernetes on cloud infrastructure

## 📈 Star History

<a href="https://star-history.com/#Deepak09-design/terraform-practice&Date">
  <img src="https://api.star-history.com/svg?repos=Deepak09-design/terraform-practice&type=Date" alt="Star History Chart" width="600">
</a>

## 👨‍💻 Author

<div align="center">

**Deepak Gouda**

[![GitHub](https://img.shields.io/badge/GitHub-Deepak09--design-181717?style=for-the-badge&logo=github)](https://github.com/Deepak09-design)
[![Email](https://img.shields.io/badge/Email-deepakgouda900@gmail.com-D14836?style=for-the-badge&logo=gmail&logoColor=white)](mailto:deepakgouda900@gmail.com)

⭐ If this repo helped you, give it a star!

<img src="https://capsule-render.vercel.app/api?type=waving&color=gradient&customColorList=6,12,24&height=110&section=footer" width="100%" alt="footer">

</div>