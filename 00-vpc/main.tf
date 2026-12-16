module "vpc" {
    #source = "../../terraform-aws-vpc"
    source = "git::https://github.com/bisavarsha2306/terraform-aws-vpc.git?ref=main"
    Project = var.Project
    Environment = var.Environment
}