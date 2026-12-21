resource "local_file" "test1" {
  filename = "test1.txt"
  content  = var.content
}