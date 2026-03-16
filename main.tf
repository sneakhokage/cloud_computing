provider "aws" {
  region     = "eu-north-1"
  access_key = "***"
  secret_key = "***"
}

resource "aws_ecs_cluster" "lab9_cluster" {
  name = "az104-09-ecs-sneakhokage"
}

resource "aws_ecs_cluster_capacity_providers" "lab9_providers" {
  cluster_name = aws_ecs_cluster.lab9_cluster.name
  capacity_providers = ["FARGATE"]
}

resource "aws_ecs_task_definition" "lab9_task" {
  family                   = "az104-09-app-sneakhokage"
  requires_compatibilities = ["FARGATE"]
  network_mode             = "awsvpc"
  cpu                      = 256
  memory                   = 512

  container_definitions = jsonencode([
    {
      name      = "hello-world"
      image     = "nginx:latest"
      essential = true
      portMappings = [
        {
          containerPort = 80
          hostPort      = 80
        }
      ]
    }
  ])
}