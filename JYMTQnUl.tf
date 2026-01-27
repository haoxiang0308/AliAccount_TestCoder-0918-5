variable "instance_names" {
  description = "List of instance names to create"
  type        = list(string)
  default     = ["web-server-1", "web-server-2", "db-server-1", "cache-server-1"]
}

resource "aws_instance" "example" {
  count         = length(var.instance_names)
  ami           = "ami-0c55b159cbfafe1f0"
  instance_type = "t2.micro"
  tags = {
    Name = var.instance_names[count.index]
  }
}