
variable "project_name" {
    default = "Roboshop"
}
variable "Environment" {
    default = "DEV"
}
variable "common_tags"{ 
    default = {
        terraform = true
        Component = "app-lb"
        env = "dev"

    }
}
variable "zone_name" {
  default = "roboshopservice.store"
}

variable "zone_id" {
  default = "Z037034227WXO956D2R9Q"
}
