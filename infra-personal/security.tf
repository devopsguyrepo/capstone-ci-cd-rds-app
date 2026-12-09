resource "aws_security_group" "alb" {
  name        = "capstone-personal-alb-sg"
  description = "Allow public HTTP traffic to the personal Capstone ALB"
  vpc_id      = data.aws_vpc.default.id

  ingress {
    description = "Public HTTP access"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    description = "Allow outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "capstone-personal-alb-sg"
  }
}

resource "aws_security_group" "ecs" {
  name        = "capstone-personal-ecs-sg"
  description = "Allow application traffic only from the personal ALB"
  vpc_id      = data.aws_vpc.default.id

  ingress {
    description     = "Application traffic from ALB"
    from_port       = 5000
    to_port         = 5000
    protocol        = "tcp"
    security_groups = [aws_security_group.alb.id]
  }

  egress {
    description = "Allow outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "capstone-personal-ecs-sg"
  }
}

resource "aws_security_group" "rds" {
  name        = "capstone-personal-rds-sg"
  description = "Allow PostgreSQL traffic only from personal ECS tasks"
  vpc_id      = data.aws_vpc.default.id

  ingress {
    description     = "PostgreSQL from ECS"
    from_port       = 5432
    to_port         = 5432
    protocol        = "tcp"
    security_groups = [aws_security_group.ecs.id]
  }

  egress {
    description = "Allow outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "capstone-personal-rds-sg"
  }
}
