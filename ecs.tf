resource "aws_ecs_task_definition" "app" {
  family                   = "ssm-app"
  requires_compatibilities = ["FARGATE"]
  network_mode             = "awsvpc"
  cpu                      = 256
  memory                   = 512
  execution_role_arn       = aws_iam_role.ecs_task_role.arn
  task_role_arn            = aws_iam_role.ecs_task_role.arn

  container_definitions = jsonencode([
    {
      name  = "app"
      image = "${var.ecr_repo_url}:latest"

      secrets = [
        {
          name      = "DB_PASSWORD"
          valueFrom = "/prod/app/db_password"
        }
      ]
    }
  ])
}
