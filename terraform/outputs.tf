output "environment_servers" {
  value = {
    for idx, env in var.environments :
    env => aws_instance.env_servers[idx].public_ip
  }
}
