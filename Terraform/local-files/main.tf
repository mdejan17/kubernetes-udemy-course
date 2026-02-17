terraform {
  required_providers {
    local = {
      source = "hashicorp/local"
      version = "< 2.7.0"
    }
  }
}
resource "local_file" "pet" {
  filename = var.filename
  //content = var.file-content["statement1"]
  content = "My fav pet is ${random_pet.my-pet.id}"
  file_permission = var.file_permission
  depends_on = [ random_pet.my-pet ]
  lifecycle {
    create_before_destroy = true
    //prevent_destroy = true
    //ignore_changes = [ 
     // file_permission //any valid resource attribute
     //]
     //ignore_changes = all
  }
}
 resource "random_pet" "my-pet" {
    //prefix = var.prefix2[1]
    prefix = data.local_file.smtn.content
    separator = var.separator
    length = var.length
}

output "pet-name" {
  value = random_pet.my-pet.id
  description = "Record the value of pet generated"
}

data "local_file" "smtn" {
  filename = "data.txt"
}     

resource "local_file" "clone" {
  filename = var.clone_files[count.index]
  content = "Im a clone"
  count = length(var.clone_files)
} //removing one element, on next apply all the elements not deleted will be recreated

resource "local_file" "super_clone" {
  filename= each.value
  for_each = var.super_clones
  //or if clone_files is a list then toset(var.clone_files)
  content = "Im a super clone"
}