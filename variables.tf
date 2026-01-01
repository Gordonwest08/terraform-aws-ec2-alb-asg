variable "instance_type" {
  type        = string
  description = "the instance type of my ec2"


}


variable "environment" {
  description = "Environment name (dev, test, prod)"
  type        = string

}


  
variable "aws_region" {
  type = string
  
}