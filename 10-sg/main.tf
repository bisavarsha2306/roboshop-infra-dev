/* module "mongodb_sg" {
    source  = "git::https://github.com/bisavarsha2306/terraform-aws-sg.git?ref"
    Project = var.Project
    Environment = var.Environment
    sg_name = var.mongodb_sg_name
    vpc_id =  local.vpc_id
}

module "redis_sg" {
    source  = "git::https://github.com/bisavarsha2306/terraform-aws-sg.git?ref"
    Project = var.Project
    Environment = var.Environment
    sg_name = var.redis_sg_name
    vpc_id =  local.vpc_id
} */

module "sg" {
    count   = length(var.sg_name)
    source  = "git::https://github.com/bisavarsha2306/terraform-aws-sg.git?ref"
    project = var.Project
    Environment = var.Environment
    sg_name = replace(var.sg_name[count.index], "_", "-")
    vpc_id =  local.vpc_id
}
