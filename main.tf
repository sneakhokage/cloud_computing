provider "aws" {
  region     = "eu-north-1"
  access_key = "***"
  secret_key = "***"
}

resource "aws_backup_vault" "lab10_vault" {
  name = "az104-10-vault-sneakhokage"
}

resource "aws_backup_plan" "lab10_plan" {
  name = "az104-10-plan-sneakhokage"

  rule {
    rule_name         = "daily-backup"
    target_vault_name = aws_backup_vault.lab10_vault.name
    schedule          = "cron(0 12 * * ? *)"

    lifecycle {
      delete_after = 14
    }
  }
}