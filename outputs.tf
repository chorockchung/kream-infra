output "public_ip" {
  description = "생성된 서버의 공인 IP"
  value       = aws_instance.kream.public_ip
}
output "ssh_command" {
  description = "바로 쓸 SSH 접속 명령"
  value       = "ssh -i ~/.ssh/${var.key_name}.pem ubuntu@${aws_instance.kream.public_ip}"
}
