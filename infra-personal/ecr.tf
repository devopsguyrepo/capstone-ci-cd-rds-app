resource "aws_ecr_repository" "app" {
  name                 = "capstone-personal-user-api"
  image_tag_mutability = "MUTABLE"
  force_delete         = false

  image_scanning_configuration {
    scan_on_push = true
  }

  encryption_configuration {
    encryption_type = "AES256"
  }

  tags = {
    Name = "capstone-personal-user-api"
  }
}
