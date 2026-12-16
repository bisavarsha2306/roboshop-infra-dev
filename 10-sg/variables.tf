variable "Project" {
    default  =  "roboshop"
}

variable "Environment" {
    default  =  "dev"
}

/*variable "mongodb_sg_name" {
    default  =  "mongodb"
}

variable "redis_sg_name" {
    default  =  "redis"
}*/

variable "sg_name" {
    default = [
        "mongodb", "redis", "mysql", "rabbitmq",
        "catalogue", "user", "cart", "shipping","payment",
        "backend_alb",
        "frontend",
        "frontend_alb",
        "bastion", "vpn",
    ]
}