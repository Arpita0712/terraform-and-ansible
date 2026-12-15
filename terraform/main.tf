resource "aws_key_pair" "my_key" {
  key_name   =var.key_name
  public_key = file(pathexpand("~/.ssh/id_rsa.pub"))
}
data "aws_vpc" "my_vpc" {
  default = true
}

resource "aws_instance" "my_instance" {
    for_each = local.environment_instances

  ami           = lookup({
                    ubuntu       = data.aws_ami.ubuntu.id,
                    rhel         = data.aws_ami.rhel.id,
                    amazon-linux = data.aws_ami.amazon_linux.id
                  }, each.value.os) 

  instance_type = each.value.instance_type
  key_name      = var.key_name
  vpc_security_group_ids = [
  each.value.role == "master"
  ? aws_security_group.master_sg.id
  : aws_security_group.worker_sg.id
]

  root_block_device {
    volume_size = each.value.volume_size
    volume_type = "gp3"
    encrypted = true
  } 
  
  tags = {
    Name = each.key
    InstanceType = each.value.instance_type
    OS = each.value.os
    role = each.value.role
    environment = each.value.environment
    Project = "terraform-ansible-lab"
  }
}

locals {
  environment_instances = merge([
    for env in var.environments : {
      for name, config in var.instances :
      "${env}-${name}" => merge(config, {
        environment = env
        role        = name == "master" ? "master" : "worker"
      })
    }
  ]...)
}