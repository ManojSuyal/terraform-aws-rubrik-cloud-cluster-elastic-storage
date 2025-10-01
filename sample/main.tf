# Configure the AWS Provider
provider "aws" {
  region  = var.region
  profile = var.profile
}
data "aws_secretsmanager_secret_version" "rubrik_secret_version" {
  secret_id = var.rubrik_polaris_secrets
}

# data "aws_secretsmanager_secret_version" "rubrik_secret_version" {
#   secret_id = "rubrik-polaris-secrets"
# }

locals {
  secret_json = jsondecode(data.aws_secretsmanager_secret_version.rubrik_secret_version.secret_string)
}

# Configure the Polaris Provider
provider "polaris" {
  credentials = jsonencode(local.secret_json["credentials"])
}


locals {
  static_creation_date = formatdate("DD MMM YYYY hh:mm:ss ZZZ", timestamp())
  static_updated_date  = formatdate("DD MMM YYYY hh:mm:ss ZZZ", timestamp())
}


################################################################################
#Rubrick Cluster on CLoud deployment
################################################################################
module "rubrik_cloud_cluster" {
  source = "../"

  aws_subnet_id                                     = var.aws_subnet_id
  aws_ami_filter                                    = var.aws_ami_filter
  aws_image_id                                      = var.aws_image_id
  cluster_name                                      = var.cluster_name
  admin_email                                       = var.admin_email
  admin_password                                    = local.secret_json["admin_password"]
  dns_search_domain                                 = var.dns_search_domain
  dns_name_servers                                  = var.dns_name_servers
  ntp_server1_name                                  = var.ntp_server1_name
  cluster_disk_type                                 = var.cluster_disk_type
  cluster_disk_size                                 = var.cluster_disk_size
  aws_instance_type                                 = var.aws_instance_type
  aws_tags                                          = var.aws_tags
  number_of_nodes                                   = var.number_of_nodes
  aws_instance_imdsv2                               = var.aws_instance_imdsv2
  aws_disable_api_termination                       = var.aws_disable_api_termination
  rubrik_hosts_cidrs                                = var.rubrik_hosts_cidrs
  aws_key_pair_name                                 = var.aws_key_pair_name
  create_s3_vpc_endpoint                            = var.create_s3_vpc_endpoint
  register_cluster_with_rsc                         = var.register_cluster_with_rsc
  aws_cloud_cluster_ec2_instance_profile_name       = var.aws_cloud_cluster_ec2_instance_profile_name
  aws_cloud_cluster_ec2_instance_profile_precreated = var.aws_cloud_cluster_ec2_instance_profile_precreated
  aws_vpc_cloud_cluster_nodes_sg_name               = var.aws_vpc_cloud_cluster_nodes_sg_name
  rubrik_node_asg_prefix_list_name                  = var.rubrik_node_asg_prefix_list_name
}
