variable "project_name" {
    default = "Roboshop"
}
variable "Environment" {
    default = "DEV"
}
variable "common_tags"{ 
    default = {
        terraform = true
        component = "vpn"
        Project = "Roboshop"
        Environment= "DEV"
    }
}
