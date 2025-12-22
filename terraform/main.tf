provider "aws" {
  region = var.region
}

resource "aws_instance" "env_servers" {
  count         = length(var.environments)
  ami           = "ami-03f4878755434977f" # Ubuntu 22.04 LTS
  instance_type = var.instance_type
  key_name      = var.key_name

  tags = {
    Name        = "release-${var.environments[count.index]}"
    Environment = var.environments[count.index]
    Project     = "release-management"
  }
}
