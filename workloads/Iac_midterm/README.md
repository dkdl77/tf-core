# Ticket 인프라 — Terraform (IaC 중간 프로젝트)

Ticket 예매 서비스(Docker Compose: nginx · backend · MySQL · Redis)를 AWS에 배포하는 Terraform 코드다.
코드 1벌로 dev와 prod를 독립된 State로 생성한다.

## 구성

- VPC 1개, public 서브넷 2개 · private 서브넷 2개 (AZ 2a · 2c), NAT 게이트웨이 1개
- ALB(80) → Target Group(8080, `/healthz`) → ASG (private 서브넷)
- EC2는 SSM으로만 접속 (SSH 미허용), user_data로 애플리케이션 자동 배포

```
.
├── providers.tf            # backend "s3" (key 없음)
├── locals.tf
├── variables.tf
├── main.tf                 # network → platform → workload 연결
├── outputs.tf
├── terraform.tfvars        # 공통 값
├── env.dev.tfvars · env.prod.tfvars
├── env.dev.backend.hcl · env.prod.backend.hcl
├── .tflint.hcl
└── modules/
    ├── network/            # VPC · 서브넷 · IGW · NAT · 라우팅
    ├── platform/           # ALB · TG · Listener · ALB SG · IAM(SSM)
    └── workload/           # Launch Template · ASG · 인스턴스 SG · user_data
```

## 사전 조건

- Terraform `>= 1.17.0`, AWS CLI v2, tflint
- `aws configure` 후 `aws sts get-caller-identity`로 자격 증명 확인 (리전 `ap-northeast-2`)
- State 버킷 `tf-core-tfstate-kdt24` (수업 Ch04.03 lab01). 다른 계정에서 실행하면 `providers.tf`의 `bucket`을 자신의 버킷으로 바꾼다
- 전달할 비밀 값 없음. DB 비밀번호는 인스턴스 부팅 시 자동 생성된다

## 실행 방법

### dev

```bash
terraform init -backend-config="env.dev.backend.hcl" -reconfigure
terraform plan -var-file="env.dev.tfvars"
terraform apply -var-file="env.dev.tfvars"
```

### prod

```bash
terraform init -backend-config="env.prod.backend.hcl" -reconfigure
terraform apply -var-file="env.prod.tfvars"
```

환경을 바꿀 때는 `-reconfigure`로 backend를 먼저 전환한다. apply 전에 `grep key .terraform/terraform.tfstate`로 현재 key를 확인한다.

### 접속 확인

1. `terraform output endpoint`로 ALB 주소를 확인한다.
2. user_data가 이미지를 빌드하므로 약 10~15분 기다린다.
3. Target Group `ticket-{env}-tg-app`의 대상이 `healthy`인지 확인한다.
4. `curl http://{ALB 주소}/healthz` 또는 브라우저로 접속한다.

## 정리 방법

```bash
terraform init -backend-config="env.dev.backend.hcl" -reconfigure
terraform destroy -var-file="env.dev.tfvars"

terraform init -backend-config="env.prod.backend.hcl" -reconfigure
terraform destroy -var-file="env.prod.tfvars"
```

정리 후 확인:

```bash
terraform state list            # 각 환경에서 결과 없음
aws resourcegroupstaggingapi get-resources --region ap-northeast-2 \
  --tag-filters Key=Project,Values=ticket \
  --query 'ResourceTagMappingList[].ResourceARN'
```

유지하는 리소스: S3 State 버킷(`prevent_destroy`), 기본 VPC(과금 없음).

## 코드 검증

```bash
terraform fmt -check -recursive
terraform validate
tflint --init && tflint --recursive
```
