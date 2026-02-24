variable "network_name" {
  description = "the name of the vpc"
  type        = string

}
variable "subnets" {
  description = "the subnets for the vpc"
  type = map(object({
    cidr   = string
    region = string
  }))

}
