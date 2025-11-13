# Terraform VPC + EC2 Lab

Практична вправа з Terraform і AWS:

- власна VPC із публічною та приватною підмережами;
- Internet Gateway та NAT Gateway з Elastic IP;
- два EC2 (bastion + private) з окремими security group’ами;
- повний цикл: деплой → перевірка → видалення.

> Весь код лежить у [terraform/](terraform). Кеш `.terraform/` та стейти `*.tfstate*` не трекаються.

---

## Архітектура

```
Internet ─ IGW ─ Public Subnet ─ Bastion EC2 ─ NAT ─ Private Subnet ─ Private EC2 ─ Internet
```

![Architecture](./img/image.png)

---

## Структура

```
img/          # докази (скріни)
terraform/
  main.tf     # підключення модулів + outputs
  variables.tf
  terraform.tf
  modules/
    vpc/
    security/
    ec2/
```

---

## Вхідні змінні

| Змінна | Опис | Default |
|--------|------|---------|
| aws_region | Регіон AWS | eu-central-1 |
| vpc_cidr | CIDR VPC | 10.10.0.0/16 |
| public_subnet_cidr | CIDR публічної підмережі | 10.10.1.0/24 |
| private_subnet_cidr | CIDR приватної підмережі | 10.10.2.0/24 |
| instance_type | Тип EC2 | t3.micro |
| ami | Образ | ami-0f78f0f0c76cef16f |
| key_name | Назва key pair | mykhailo-ssh |
| my_public_ip | Довіраний CIDR для SSH | 31.61.246.82 |

---

## Як запустити

```bash
terraform -chdir=terraform init
terraform -chdir=terraform plan
terraform -chdir=terraform apply
```

Після роботи не забудь `terraform -chdir=terraform destroy`.

SSH:
```bash
ssh -i /Users/mykhailo/Downloads/mykhailo-ssh.pem ec2-user@<public_ip>
ssh-add /Users/mykhailo/Downloads/mykhailo-ssh.pem
ssh -A ec2-user@<public_ip>
ssh ec2-user@<private_ip>
```

---

## Скріни

| Крок | Зображення |
|------|------------|
| Логін у AWS | ![Login](./img/Terraform-login-to-aws-account-1.png) |
| AWS CLI & доступ | ![CLI](./img/test-success-terraform-login-2.png) |
| Створення S3 бакета | ![Bucket create](./img/create-s3-bucket-for-terraform-3.png) |
| Бакет створено | ![Bucket ready](./img/created-s3-bucket-result-4.png) |
| terraform init | ![Init](./img/successfuly-run-terraform-init-5.png) |
| terraform apply | ![Apply](./img/success-tf-apply.png) |
| EC2/VPC у консолі | ![AWS resources](./img/success-create-instances-aws.png) |
| SSH на публічну EC2 | ![Public SSH](./img/success-connect-to-public-vm.png) |
| SSH із публічної на приватну | ![Pub→Priv](./img/success-connect-from-pub-to-priv-vm.png) |
| Ping з приватної EC2 | ![Ping](./img/success-google-ping-from-priv-vm.png) |
