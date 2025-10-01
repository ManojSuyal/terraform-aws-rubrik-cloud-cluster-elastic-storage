aws_subnet_id                                     = "subnet-039f9bbc8225af11f"
aws_ami_filter                                    = ["rubrik-mp-cc-9-2-3-p8*"]
cluster_name                                      = "peprubrik01use1az1t"
admin_email                                       = "itbackupandrecoveryservices@pepsico.com"
dns_search_domain                                 = ["corp.pep.pvt"]
dns_name_servers                                  = ["169.254.169.253"]
ntp_server1_name                                  = "time.corp.pvt"
cluster_disk_type                                 = "gp3"
cluster_disk_size                                 = 512
aws_instance_type                                 = "m6i.4xlarge"
number_of_nodes                                   = 4
region                                            = "us-east-1"
profile                                           = "pep-aws-enterprise-admin-556856553074"
aws_instance_imdsv2                               = true
aws_disable_api_termination                       = false
create_s3_vpc_endpoint                            = false
register_cluster_with_rsc                         = true
aws_cloud_cluster_ec2_instance_profile_precreated = true
rubrik_hosts_cidrs                                = ["30.22.2.81/32", "30.9.136.66/32", "30.153.136.66/32", "30.201.136.36/32", "30.25.0.0/16", "0.0.0.0/0"]
aws_vpc_cloud_cluster_nodes_sg_name               = "pep-aws-rubrik-cloudcluster-use1-01-asg"
rubrik_polaris_secrets                            = "pep-aws-rubrik-cloudcluster-use1-01-cm"
rubrik_node_asg_prefix_list_name                  = "pep-aws-rubrik-cloudcluster-use1-01-pfx"
aws_cloud_cluster_ec2_instance_profile_name       = "rubrik-cces-role"
aws_key_pair_name                                 = "pep-aws-rubrik-cloudcluster-use1-01-keypair"
aws_tags = {
  "pep-environment"           = "nonprod"
  "serviceName"               = "Rubrik"
  "pep-cmdb-bus-app-name"     = ""
  "pep-cmdb-bus-app-id"       = ""
  "pep-cmdb-app-service-name" = ""
  "pep-cmdb-app-service-id"   = ""
  "pep-business-category"     = ""
  "pep-cmdb-ci-servicetype"   = ""
}


