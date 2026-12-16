variable ami_id {
  type        = string
  #default     = "ami-0055977a6e828a4f4"
  description = "The AMI ID to use for the EC2 instance"
}

variable instance_type {
  type        = string
  default     = "t3.micro"
  description = "The instance type to use for the EC2 instance"

  validation {
    condition     = contains(["t3.micro", "t3.small", "t3.medium", "t3.large"], var.instance_type)
    error_message = "The instance type must be one of: t3.micro, t3.small, t3.medium, t3.large."
  }
}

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

variable "cidr" {
    type = list
    default = ["0.0.0.0/0"]
}

variable "from_port" {
    type = number
    default = 0
}

variable "to_port" {
    type = number
    default = 0
}

variable "protocol" {
    type = string
    default = "-1"
}