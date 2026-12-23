resource "random_password" "infrahash_db_password" {
  length           = 20
  special          = true
  override_special = "!#$%^&*()-_=+[]{}<>:?"
}

resource "aws_db_subnet_group" "infrahash_db_subnet_group" {
  name       = "infrahash-db-subnet-group"
  subnet_ids = var.private_subnet_ids

  tags = {
    Name = "infrahash-db-subnet-group"
  }
}

resource "aws_security_group" "rds_sg" {
  name        = "infrahash-rds-sg"
  description = "Allow PostgreSQL access from EKS app and management node"
  vpc_id      = var.vpc_id

  ingress {
    description     = "PostgreSQL from app SG"
    from_port       = 5432
    to_port         = 5432
    protocol        = "tcp"
    security_groups = [var.app_security_group_id]
  }

  ingress {
    description     = "PostgreSQL from management SG"
    from_port       = 5432
    to_port         = 5432
    protocol        = "tcp"
    security_groups = [var.management_security_group_id]
  }


  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = { Name = "infrahash-rds-sg" }
}

resource "aws_security_group_rule" "rds_from_eks_cluster_sg" {
  type                     = "ingress"
  from_port                = 5432
  to_port                  = 5432
  protocol                 = "tcp"
  security_group_id        = aws_security_group.rds_sg.id
  source_security_group_id = var.eks_cluster_security_group_id
  description              = "PostgreSQL from EKS cluster security group"
}

resource "aws_db_instance" "infrahash_db" {
  identifier              = "infrahash-db"
  engine                  = "postgres"
  engine_version          = var.engine_version
  instance_class          = var.instance_class
  allocated_storage       = var.allocated_storage
  db_subnet_group_name    = aws_db_subnet_group.infrahash_db_subnet_group.name
  db_name                 = "infrahash"
  vpc_security_group_ids  = [aws_security_group.rds_sg.id]
  username                = "infrahash_admin"
  password                = random_password.infrahash_db_password.result
  publicly_accessible     = false
  multi_az                = var.multi_az
  skip_final_snapshot     = var.skip_final_snapshot
  backup_retention_period = var.backup_retention_period
  deletion_protection     = var.deletion_protection

  tags = {
    Name    = "infrahash-db"
    Project = "InfraHash"
  }
}

resource "aws_secretsmanager_secret" "infrahash_db_secret" {
  name        = "infrahash-db-credentials"
  description = "Database credentials for InfraHash app and EKS workloads"
}

resource "aws_secretsmanager_secret_version" "infrahash_db_secret_value" {
  secret_id = aws_secretsmanager_secret.infrahash_db_secret.id
  secret_string = jsonencode({
    username = aws_db_instance.infrahash_db.username
    password = random_password.infrahash_db_password.result
    host     = aws_db_instance.infrahash_db.address
    port     = aws_db_instance.infrahash_db.port
    dbname   = aws_db_instance.infrahash_db.db_name
    engine   = aws_db_instance.infrahash_db.engine
  })
}

