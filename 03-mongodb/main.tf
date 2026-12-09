module "mongodb_instance" {
    source  = "terraform-aws-modules/ec2-instance/aws"
    ami = data.aws_ami.ami.id
    key_name = "DevOps_AWS"
    instance_type = "t3.small"
    subnet_id = local.db_subnet_id
    vpc_security_group_ids = [data.aws_ssm_parameter.mongodb_sg.value]
    user_data = file("mongodb.sh")
    tags = merge(
    {
        Name = "${var.project_name}-mongodb-${var.Environment}"
    },var.common_tags
  )
  
}


resource "aws_route53_record" "mongodb" {
  zone_id = var.zone_id
  name    = "${var.common_tags.component}"-"${var.common_tags.env}"
  type    = "A"
  ttl     = 300
  records = [module.mongodb_instance.private_ip]
}