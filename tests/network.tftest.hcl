mock_provider "aws" {}

run "default_topology" {
  command = plan

  assert {
    condition     = length(output.network_topology.public_cidrs) == 2 && length(output.network_topology.isolated_cidrs) == 2
    error_message = "Expected two public and two isolated subnets."
  }

  assert {
    condition     = toset(values(output.network_topology.public_cidrs)) == toset(["10.42.0.0/24", "10.42.1.0/24"])
    error_message = "Public CIDRs changed unexpectedly."
  }

  assert {
    condition     = toset(values(output.network_topology.isolated_cidrs)) == toset(["10.42.10.0/24", "10.42.11.0/24"])
    error_message = "Isolated CIDRs changed unexpectedly."
  }

  assert {
    condition     = alltrue([for enabled in concat(output.network_topology.public_auto_ip, output.network_topology.isolated_auto_ip) : !enabled])
    error_message = "Automatic public IPv4 assignment must remain disabled."
  }

  assert {
    condition     = output.network_topology.public_destination == "0.0.0.0/0" && output.network_topology.public_assocs == 2 && output.network_topology.isolated_assocs == 2
    error_message = "The expected public route or route table associations are missing."
  }

  assert {
    condition     = output.network_topology.dns_support && output.network_topology.dns_hostnames
    error_message = "VPC DNS features must be enabled."
  }
}

run "reject_duplicate_azs" {
  command = plan
  variables {
    availability_zones = ["ap-south-1a", "ap-south-1a"]
  }
  expect_failures = [var.availability_zones]
}

run "reject_wrong_cidr_prefix" {
  command = plan
  variables {
    vpc_cidr = "10.42.0.0/15"
  }
  expect_failures = [var.vpc_cidr]
}
