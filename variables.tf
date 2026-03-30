variable "region" {
  type    = string
  default = "us-west-2"
}

variable "vpc_cidr_block" {
  type    = string
  default = "10.10.0.0/16"
}

# 4개의 퍼블릭 서브넷 변수를 하나의 리스트로 통합
variable "public_subnets" {
  type    = list(string)
  default = [
    "10.10.0.0/20",
    "10.10.16.0/20",
    "10.10.32.0/20",
    "10.10.48.0/20"
  ]
}

# 4개의 프라이빗 서브넷 변수를 하나의 리스트로 통합
variable "private_subnets" {
  type    = list(string)
  default = [
    "10.10.64.0/20",
    "10.10.80.0/20",
    "10.10.96.0/20",
    "10.10.112.0/20"
  ]
}

variable "az_us_west_2" {
  type = list(string)
  default = [ 
    "us-west-2a",
    "us-west-2b",
    "us-west-2c",
    "us-west-2d"
    ]
}

variable "inst-type" {
  type    = string
  default = "t3.micro"
}

variable "PATH_TO_PUBLIC_KEY" {
  default = "keys/mykey.pub"
}

variable "PATH_TO_PRIVATE_KEY" {
  default = "keys/mykey"
}

# =======================================
variable "admin_security_groups" {
  description = "관리자용 독립 보안 그룹 5종 세트"
  type = map(object({
    sg_description = string
    rules = list(object({
      description = string
      # 기존 단일 port 대신, 인바운드 규칙의 기본 형태에 맞게 두 개로 나눕니다.
      from_port   = number 
      to_port     = number
      protocol    = string
      cidr_blocks = list(string)
    }))
  }))

  default = {
    # 1. SSH (TCP는 시작과 끝 포트를 동일하게 맞춥니다)
    "admin_ssh" = {
      sg_description = "Security group for Admin SSH access"
      rules = [
        { description = "SSH", from_port = 22, to_port = 22, protocol = "tcp", cidr_blocks = ["0.0.0.0/0"] }
      ]
    },
    # 2. MySQL
    "admin_mysql" = {
      sg_description = "Security group for Admin Mysql access"
      rules = [
        { description = "MySQL", from_port = 3306, to_port = 3306, protocol = "tcp", cidr_blocks = ["10.0.0.0/8"] }
      ]
    },
    # 3. Web (규칙 2개)
    "admin_web" = {
      sg_description = "Allows wellknown services for admin"
      rules = [
        { description = "HTTP", from_port = 80, to_port = 80, protocol = "tcp", cidr_blocks = ["0.0.0.0/0"] },
        { description = "HTTPS", from_port = 443, to_port = 443, protocol = "tcp", cidr_blocks = ["0.0.0.0/0"] }
      ]
    },
    # 4. Name (DNS)
    "admin_name" = {
      sg_description = "Security group for Admin NAME access"
      rules = [
        { description = "Name", from_port = 53, to_port = 53, protocol = "udp", cidr_blocks = ["0.0.0.0/0"] }
      ]
    },
    # 5. ICMP (드디어 Type과 Code가 각각 제자리를 찾았습니다!)
    "admin_icmp" = {
      sg_description = "Security group for Admin ICMP access"
      rules = [
        { description = "ICMP Ping", from_port = 8, to_port = 0, protocol = "icmp", cidr_blocks = ["0.0.0.0/0"] }
      ]
    }
  }
}