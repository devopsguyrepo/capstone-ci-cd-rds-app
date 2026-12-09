resource "aws_cloudwatch_log_group" "app" {
  name              = "/ecs/capstone-personal-user-api"
  retention_in_days = 7

  tags = {
    Name = "capstone-personal-user-api"
  }
}
