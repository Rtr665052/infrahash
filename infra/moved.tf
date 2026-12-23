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
