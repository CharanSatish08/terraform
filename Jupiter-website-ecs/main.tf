#configure aws provider
provider "aws" {
    region  = var.region
    profile = "terraform-user"
}

#create vpc using module
module "vpc" {
    source = "../modules/vpc"
    region                   = var.region
    vpc_cidr                 = var.vpc_cidr
    public_subnet_az1_cidr   = var.public_subnet_az1_cidr
    public_subnet_az2_cidr   = var.public_subnet_az2_cidr
    private_subnet_az1_cidr  = var.private_subnet_az1_cidr
    private_subnet_az2_cidr  = var.private_subnet_az2_cidr
    project_name             = var.project_name
}