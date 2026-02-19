resource "aws_s3_bucket" "main" {
  bucket = "${var.env}-terraform-demo-bucket-${random_id.rand.hex}"

  tags = {
    Name = "${var.env}-bucket"
  }
}

resource "random_id" "rand" {
  byte_length = 4
}
