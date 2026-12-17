output "vpc_id" {
  value = aws_vpc.this.id
}

output "public_subnet_ids" {
  value = { for az, subnet in aws_subnet.public : az => subnet.id }
}

output "isolated_subnet_ids" {
  value = { for az, subnet in aws_subnet.isolated : az => subnet.id }
}

output "topology" {
  value = {
    public_cidrs       = { for az, subnet in aws_subnet.public : az => subnet.cidr_block }
    isolated_cidrs     = { for az, subnet in aws_subnet.isolated : az => subnet.cidr_block }
    public_auto_ip     = [for subnet in aws_subnet.public : subnet.map_public_ip_on_launch]
    isolated_auto_ip   = [for subnet in aws_subnet.isolated : subnet.map_public_ip_on_launch]
    public_destination = aws_route.public_internet.destination_cidr_block
    dns_support        = aws_vpc.this.enable_dns_support
    dns_hostnames      = aws_vpc.this.enable_dns_hostnames
    isolated_assocs    = length(aws_route_table_association.isolated)
    public_assocs      = length(aws_route_table_association.public)
  }
}
