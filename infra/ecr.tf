resource "aws_ecr_repository" "app" {
  name                 = "ecsv1-threatmod"
  image_tag_mutability = "MUTABLE"
}