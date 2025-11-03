##########################
# VARS MODULE
##########################

module "vars" {
  source = "./lab_var"

  lab_file = var.lab_file
}

##########################
# TAGGING MODULE
##########################

module "tagging" {
  source = "./common_modules/tagging"

  environment    = local.global_tags.environment
  provisioned_by = local.global_tags.provisioned_by
  project        = local.global_tags.project
  owner          = local.global_tags.owner
}

##########################
# LAB01
##########################

#module "ec2" {
#  source = "./common_modules/ec2"
#  tags = module.tagging.tags
#  instance_name = local.configuration.ec2.instance_name
#  user_data = local.configuration.ec2.user_data
#}

##########################
# LAB02
##########################

#module "ec2" {
#  for_each = local.configuration.ec2
#  source = "./common_modules/ec2"
#  tags = module.tagging.tags
#  instance_name = each.value.instance_name
#  user_data = try(each.value.user_data, null)
#  subnet_id = each.value.instance_type == "public" ? module.network.public_subnet_ids[0] : module.network.private_subnet_ids[0]
#  key_name = "lab02"
#  vpc_security_group_ids = [module.security_group[each.key].id]
#}
#
#module "security_group" {
#  for_each = local.configuration.security_group
#  source = "./common_modules/security_group"
#  tags = module.tagging.tags
#  name = each.value.name
#  description = each.value.description
#  vpc_id = module.network.vpc_id
#  ingress_rules = [
#    for rule in try(each.value.ingress_rules, []) : {
#      from_port   = rule.from_port
#      to_port     = rule.to_port
#      protocol    = rule.protocol
#      cidr_blocks = try(rule.cidr_blocks, [local.configuration.network.cidr_block])
#  }]
#  egress_rules = try(each.value.egress_rules, null)
#}
#
#module "elastic_block_store" {
#  tags = module.tagging.tags
#  source = "./common_modules/elastic_block_store"
#  availability_zone = module.ec2["public"].availability_zone
#  volume_name = local.configuration.ebs.volume_name
#}
#
#module "ebs_attachment" {
#  tags = module.tagging.tags
#  source = "./common_modules/ebs_attachment"
#  volume_id = module.elastic_block_store.id
#  instance_id = module.ec2["public"].id
#}
#
#module "network" {
#  source = "./common_modules/network"
#  tags = module.tagging.tags
#  vpc_name = local.configuration.network.vpc_name
#  cidr_block = local.configuration.network.cidr_block
#}

##########################
# LAB03
##########################

#module "s3" {
#  source = "./common_modules/s3"
#  global_variables = local.global_variables
#  tags = module.tagging.tags
#  bucket = local.configuration.bucket
#}
#
#output "website_endpoint" {
#  value = module.s3.website_endpoint
#}

##########################
# LAB04
##########################

#module "security_group" {
#  source = "./common_modules/security_group"
#  tags = module.tagging.tags
#  name = local.configuration.security_group.name
#  description = local.configuration.security_group.description
#  vpc_id = module.network.vpc_id
#  ingress_rules = try(local.configuration.security_group.ingress_rules, null)
#  egress_rules = try(local.configuration.security_group.egress_rules, null)
#}
#
#module "network" {
#  source = "./common_modules/network"
#  tags = module.tagging.tags
#  vpc_name = local.configuration.network.vpc_name
#  cidr_block = local.configuration.network.cidr_block
#}
#
#module "autoscaling_group" {
#  source = "./common_modules/autoscaling_group"
#  tags = module.tagging.tags
#  vpc_id = module.network.vpc_id
#  subnets = module.network.public_subnet_ids
#  alb_tg_name = local.configuration.application_load_balancer.target_group_name
#  alb_name = local.configuration.application_load_balancer.name
#  template_name_prefix = local.configuration.launch_template.name_prefix
#  template_image_id = local.configuration.launch_template.image_id
#  template_instance_type = local.configuration.launch_template.instance_type
#  security_group_id = module.security_group.id
#  asg_name_prefix = local.configuration.autoscaling_group.name_prefix
#  asg_min_size = local.configuration.autoscaling_group.min_size
#  asg_max_size = local.configuration.autoscaling_group.max_size
#  asg_desired_capacity = local.configuration.autoscaling_group.desired_capacity
#}
#
#output "alb_dns_name" {
#  value = module.autoscaling_group.alb_dns_name
#}
