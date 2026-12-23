moved {
  from = aws_vpc.main_vpc
  to   = module.network.aws_vpc.main_vpc
}

moved {
  from = aws_internet_gateway.igw
  to   = module.network.aws_internet_gateway.igw
}

moved {
  from = aws_route_table.public
  to   = module.network.aws_route_table.public
}

moved {
  from = aws_subnet.public_1
  to   = module.network.aws_subnet.public_1
}

moved {
  from = aws_subnet.public_2
  to   = module.network.aws_subnet.public_2
}

moved {
  from = aws_subnet.private_1
  to   = module.network.aws_subnet.private_1
}

moved {
  from = aws_subnet.private_2
  to   = module.network.aws_subnet.private_2
}

moved {
  from = aws_route_table_association.public_a
  to   = module.network.aws_route_table_association.public_a
}

moved {
  from = aws_route_table_association.public_b
  to   = module.network.aws_route_table_association.public_b
}

moved {
  from = aws_eip.nat_1
  to   = module.network.aws_eip.nat_1
}

moved {
  from = aws_nat_gateway.nat_1
  to   = module.network.aws_nat_gateway.nat_1
}

moved {
  from = aws_eip.nat_2
  to   = module.network.aws_eip.nat_2
}

moved {
  from = aws_nat_gateway.nat_2
  to   = module.network.aws_nat_gateway.nat_2
}

moved {
  from = aws_route_table.private_1
  to   = module.network.aws_route_table.private_1
}

moved {
  from = aws_route_table.private_2
  to   = module.network.aws_route_table.private_2
}

moved {
  from = aws_route_table_association.private_a
  to   = module.network.aws_route_table_association.private_a
}

moved {
  from = aws_route_table_association.private_b
  to   = module.network.aws_route_table_association.private_b
}

moved {
  from = aws_ecr_repository.infrahash_repo
  to   = module.ecr.aws_ecr_repository.infrahash_repo
}

moved {
  from = random_password.infrahash_db_password
  to   = module.rds.random_password.infrahash_db_password
}

moved {
  from = aws_db_subnet_group.infrahash_db_subnet_group
  to   = module.rds.aws_db_subnet_group.infrahash_db_subnet_group
}

moved {
  from = aws_security_group.rds_sg
  to   = module.rds.aws_security_group.rds_sg
}

moved {
  from = aws_security_group_rule.rds_from_eks_cluster_sg
  to   = module.rds.aws_security_group_rule.rds_from_eks_cluster_sg
}

moved {
  from = aws_db_instance.infrahash_db
  to   = module.rds.aws_db_instance.infrahash_db
}

moved {
  from = aws_secretsmanager_secret.infrahash_db_secret
  to   = module.rds.aws_secretsmanager_secret.infrahash_db_secret
}

moved {
  from = aws_secretsmanager_secret_version.infrahash_db_secret_value
  to   = module.rds.aws_secretsmanager_secret_version.infrahash_db_secret_value
}
