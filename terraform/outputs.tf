output "instance_details" {
  value = { 
    for name ,instance in aws_instance.my_instance : name => {
      public_ip  = instance.public_ip
      private_ip = instance.private_ip
      instance_id = instance.id
      instance_type = instance.instance_type
      volume_size = instance.root_block_device[0].volume_size
    }
  }
}