variable "aws_region" {
  description = "The AWS region to deploy resources in"
  type        = string
}

variable "key_name" {
  description = "The name of the AWS key pair to use for the instance"
  type        = string
}

variable "instances" {
  description = "Ec2 and its OS"
  type        = map(object({
    os = string
    volume_size = number
    instance_type = string
  })
  )
  default = {
    master = {
      os = "ubuntu"
      volume_size = 5
      instance_type = "t2.micro"
    }
    worker = {
      os = "ubuntu"
      volume_size = 7
      instance_type = "t2.micro"
    }
    worker2 = { 
      os = "rhel"
      volume_size = 6
      instance_type = "t2.micro"
    }
    worker3 = {
      os = "amazon-linux"
      volume_size = 4
      instance_type = "t2.micro"
    }   
  }
}
variable "my_ip" {
  description = "My public IP address for SSH"
  type        = string
}
variable "environments" {
  description = "Environments "
  type = set(string)
  default = ["dev"]
}