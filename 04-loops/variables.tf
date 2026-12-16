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
    type = list
    default = ["mongodb", "redis", "mysql", "rabbitmq", "catalogue", "user", "cart", "shipping", "payment", "frontend"]
}

variable "zone_id" {
    default = "Z045678423FVE4B6NOEM"
}

variable "domain_name" {
    default = "doddapaneni.online"
}