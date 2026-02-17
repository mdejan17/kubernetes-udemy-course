variable "filename" {
    type = string
    default = "./pets.txt"
    description = "path to file name"
}
variable "content" {
  default = "My Favourite pet is Mrs. Wiskers"
}
variable "prefix" {
  default = "Mrs"
}
variable "separator" {
  default = "."
}
variable "length" {
  default = "2"
}
variable "file_permission" {
  default = "0700"
}
variable "prefix2" {
  default = ["Mr", "Mrs", "Sir"]
  type = list(string)
}
variable "file-content" {
  type = map(string) 
  default = {
    "statement1" = "Hello We love pets" 
    "statement2" = "We love animals"
  }
}
variable "fruit" {  //same as list but must not have same values
  default = ["apple", "bannana", "pear"]
  type = set(string)
}
//objects
variable "bella" {
  type = object({
    name = string
    color = string
    age = number
    food = list(string)
    fav_pet = bool
  })
  default = {
    name = "bella"
    color = "brown"
    age = 7
    food = [ "fish", "chicken", "turkey" ]
    fav_pet = false
  }
}
//tuple
variable "kitty" {
  type = tuple([ string, number, bool ])
  default = [ "cat", 7, true ]
}
variable "user" {
  //this asks for input from user, interactive or when executing using -var "<input>"
}
variable "clone_files" {
  default = [
    "clone1.clone",
    "clone2.clone",
    "clone3.clone"
  ]
}
variable "super_clones" {
  type = set(string)
  default = [
    "super1.clone",
    "super2.clone",
    "super3.clone"
  ]
}