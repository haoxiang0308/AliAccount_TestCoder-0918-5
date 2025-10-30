# Variáveis em Terraform para entrada de usuário

variable "region" {
  description = "Região da nuvem (ex: us-east-1)"
  type        = string
  default     = "us-east-1"
}

variable "instance_type" {
  description = "Tipo de instância para os servidores"
  type        = string
  default     = "t3.micro"
}

variable "environment" {
  description = "Ambiente de deploy (dev, staging, prod)"
  type        = string
  validation {
    condition = contains(["dev", "staging", "prod"], var.environment)
    error_message = "O ambiente deve ser 'dev', 'staging' ou 'prod'."
  }
}

variable "instance_count" {
  description = "Número de instâncias a serem criadas"
  type        = number
  default     = 1
}

variable "tags" {
  description = "Tags para aplicar aos recursos"
  type        = map(string)
  default = {
    Owner       = "team-name"
    Environment = "dev"
    Project     = "terraform-example"
  }
}

variable "ssh_key_name" {
  description = "Nome da chave SSH para acesso às instâncias"
  type        = string
}