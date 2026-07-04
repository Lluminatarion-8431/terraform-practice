# main.tf - Terraform Practice (Improved Version)

terraform {
  required_version = ">= 1.5"

  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.5"
    }
  }
}

# Resource 1: A simple text file
resource "local_file" "greeting" {
  content         = "Hello from Terraform!\nThis is my improved practice file."
  filename        = "${path.module}/greeting.txt"
  file_permission = "0644"
}

# Resource 2: A second file with different content
resource "local_file" "info" {
  content         = "Terraform is declarative.\nYou describe what you want, not how to do it."
  filename        = "${path.module}/info.txt"
  file_permission = "0644"
}

# Output: Show the full path of the created files after apply
output "created_files" {
  value = [
    local_file.greeting.filename,
    local_file.info.filename
  ]
  description = "List of files created by this configuration"
}
