module "ec2_instance" {
  source  = "terraform-aws-modules/ec2-instance/aws"
  ami = data.aws_ami.vpn.id
  key_name = "DevOps_AWS"
  instance_type = "t3.micro"
  subnet_id = data.aws_subnets.public.ids[0]
  vpc_security_group_ids = [data.aws_ssm_parameter.vpn_sg.value]
  tags = merge(
    {
        Name = "${var.project_name}-vpn-${var.Environment}"
    },var.common_tags
  )
}