variable ec2_tags {
  type        = map(string)
  default     = {
    Name = "roboshop-vars"
    Environment = "dev"
    Terraform = "true"
    Project = "roboshop"
    Component = "mongodb"
  }
}

variable "project" {
    default = "roboshop"
}

variable "environment" {
    default = "dev"
}

variable "instances" {
    type = map
    default = {
        mongodb = {
            instance_type = "t3.micro"
            port_no = 27017
        },
        redis = {
            instance_type = "t3.micro"
            port_no = 6379
        },
        mysql = {
            instance_type = "t3.micro"
            port_no = 3306
        },
        rabbitmq = {
            instance_type = "t3.micro"
            port_no = 5672
        },
        catalogue = {
            instance_type = "t3.micro"
            port_no = 8080
        },
        user = {
            instance_type = "t3.micro"
            port_no = 8080
        },
        cart = {
            instance_type = "t3.micro"
            port_no = 8080
        },
        shipping = {
            instance_type = "t3.micro"
            port_no = 8080
        },
        payment = {
            instance_type = "t3.micro"
            port_no = 8080
        },
        frontend = {
            instance_type = "t3.micro"
            port_no = 80
        }
    }
}


variable "zone_id" {
    default = "Z045678423FVE4B6NOEM"
}

variable "domain_name" {
    default = "doddapaneni.online"
}