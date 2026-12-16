data "aws_ami" "joindevops" {
    most_recent  =  true
    owners       =  ["973714476881"]

    filter  {
        name     =  "name"
        values   =  ["Redhat-9-Devops-Practice"]
    }

    filter {
        name     =  "virtualization-type"
        values   =  ["hvm"]
    }
}

data "aws_ssm_parameter" "public_subnet_ids" {
    name = "/${var.project}/${var.Environment}/public_subnet_ids"
}