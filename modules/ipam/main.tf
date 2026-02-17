resource "aws_vpc_ipam" "this" {
  description = "IPAM for ${var.project_name}"

  operating_regions {
    region_name = var.region
  }

  tags = {
    Name = "${var.project_name}-ipam"
  }
}

resource "aws_vpc_ipam_pool" "this" {
  ipam_scope_id = aws_vpc_ipam.this.private_default_scope_id
  address_family = "ipv4"
  locale         = var.region   # 🔥 VERY IMPORTANT

  tags = {
    Name = "${var.project_name}-pool"
  }
}

resource "aws_vpc_ipam_pool_cidr" "this" {
  ipam_pool_id = aws_vpc_ipam_pool.this.id
  cidr         = "10.0.0.0/16"
}

