output "vpc_id" {
  description = "The vpc id"
  value = aws_vpc.main.id
}

output "public_subnet_ids" {
  description = "The public subnet id"
  value = [aws_subnet.public_1.id, aws_subnet.public_2.id]
}

output "private_subnet_ids" {
  description = "The private subnet id"
  value = [aws_subnet.private_1.id, aws_subnet.private_2.id]
}


