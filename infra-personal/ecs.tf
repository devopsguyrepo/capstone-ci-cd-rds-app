resource "aws_ecs_cluster" "app" {
  name = "capstone-personal-cluster"

  setting {
    name  = "containerInsights"
    value = "disabled"
  }

  tags = {
    Name = "capstone-personal-cluster"
  }
}
