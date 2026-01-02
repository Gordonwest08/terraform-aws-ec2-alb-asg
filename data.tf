############################################
# Existing AWS infrastructure (data sources)
############################################

# Default VPC
data "aws_vpc" "default" {
  default = true
}

# Availability Zones
data "aws_availability_zones" "available" {
  state = "available"
}

# Public subnets in default VPC
data "aws_subnets" "public" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.default.id]
  }

  filter {
    name   = "map-public-ip-on-launch"
    values = ["true"]
  }
}
