variable "aws_region" {
  description = "AWS 리전"
  type        = string
  default     = "ap-northeast-2"
}
variable "key_name" {
  description = "SSH 접속용 키페어 이름 (AWS 등록된 것)"
  type        = string
  default     = "portfolio_october_key"
}
variable "instance_type" {
  description = "EC2 인스턴스 타입"
  type        = string
  default     = "t3.micro"
}
