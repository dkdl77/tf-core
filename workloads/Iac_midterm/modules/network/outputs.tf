output "vpc" {
  value = {
    main = {
      id         = aws_vpc.main.id
      cidr_block = aws_vpc.main.cidr_block
    }
  }
}

output "subnet" {
  value = {
    "public-a"  = { id = aws_subnet.public_a.id, cidr_block = aws_subnet.public_a.cidr_block }
    "public-c"  = { id = aws_subnet.public_c.id, cidr_block = aws_subnet.public_c.cidr_block }
    "private-a" = { id = aws_subnet.private_a.id, cidr_block = aws_subnet.private_a.cidr_block }
    "private-c" = { id = aws_subnet.private_c.id, cidr_block = aws_subnet.private_c.cidr_block }
  }
}
