resource "aws_iam_role" "bastion" {
name = local.common_tags.name # roboshop-dev-bastion 

# terraform "jsonencode" function convert a 
# terraform experssion result to valid json syntax
assume_role_policy = jsonencode ({
    version   =  "2012-10-17"
    statement =  [
        {
           Action = "sts:AssumeRole"
           Effect = "Allow"
           Sid    = ""
           Principle = {
               service = "ec2.amazonaws.com"
           }
        }
    ]
})

tags = local.common_tags
}

resource "aws_iam_role_policy_attachment" "bastion" {
    role        =  aws_iam_role.bastion.name
    policay_arn =  "arn:aws:iam::aws:policy/AdministratratorAcess"
}

resource  "aws_iam_instance_profile" "bastion" {
    name  = local.common_tags.Name 
    role  = aws_iam_role.role.name 
}