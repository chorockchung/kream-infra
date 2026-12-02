# kream-infra

Kream 프로젝트의 AWS 인프라를 **Terraform으로 코드화(IaC)**한 저장소입니다.
콘솔 클릭으로 하던 EC2·보안그룹 구성을 코드로 재현하고, 서버 부팅 시 Docker 환경까지 자동 구성합니다.

## 구성
| 파일 | 역할 |
| --- | --- |
| `main.tf` | provider, AMI 조회, 보안그룹, EC2 인스턴스 정의 |
| `variables.tf` | 리전·키페어·인스턴스 타입 입력 변수 |
| `outputs.tf` | 공인 IP, SSH 접속 명령 출력 |
| `user_data.sh` | 부팅 시 Docker 자동 설치 스크립트 |

## 만들어지는 자원
- **보안그룹** — SSH(22), HTTP(80) 인바운드 허용
- **EC2** — Ubuntu 22.04 / t3.micro / 최신 AMI 자동 선택
- **부팅 자동화** — user_data로 Docker Engine + Compose 플러그인 자동 설치

## 사용법
사전 준비: Terraform·AWS CLI 설치 후 `aws configure`로 자격증명 등록.
```bash
terraform init      # provider 다운로드·초기화
terraform plan      # 생성될 자원 미리보기
terraform apply     # 실제 생성
terraform output ssh_command   # 접속 명령 확인
terraform destroy   # 자원 삭제
```

## 변수
| 변수 | 기본값 | 설명 |
| --- | --- | --- |
| `aws_region` | `ap-northeast-2` | AWS 리전 |
| `key_name` | - | SSH 키페어 이름 (AWS 등록된 것) |
| `instance_type` | `t3.micro` | EC2 타입 |

## 주의
`terraform.tfstate`와 `*.pem`은 민감 정보라 `.gitignore`로 제외됩니다.
