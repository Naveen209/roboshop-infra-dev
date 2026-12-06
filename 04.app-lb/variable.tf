
variable "project_name" {
    default = "Roboshop"
}
variable "Environment" {
    default = "dev"
}
variable "common_tags"{ 
    default = {
        terraform = true
        Component = "app-lb"

    }
}
variable "zone_name" {
  default = "roboshopservice.store"
}

variable "zone_id" {
  default = "Z037034227WXO956D2R9Q"
}
