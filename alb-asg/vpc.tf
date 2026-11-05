//NOTE! the reason there is no igw configuration is 
//bc i default vpc already has one
data "aws_vpc" "default" {
  default = true
}

data "aws_subnets" "default" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.default.id]
  }
}

//---security group

//alb needs its own security group
resource "aws_security_group" "alb" {
    name = "${var.name}-alb-sg"
    description = "allow http from the internet"
    vpc_id = data.aws_vpc.default.id 

    ingress {
        from_port = 80
        to_port = 80 
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }

    egress {
        from_port = 0 
        to_port = 0
        protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }
} 


resource "aws_security_group" "instance" {
  name        = "${var.name}-instance-sg"
  description = "allow http from the internet"
  vpc_id      = data.aws_vpc.default.id

  ingress {
    from_port       = 80
    to_port         = 80
    protocol        = "tcp"
    security_groups = [aws_security_group.alb.id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}