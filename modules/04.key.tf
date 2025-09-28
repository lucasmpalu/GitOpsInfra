resource "aws_key_pair" "eks_key" {
  key_name   = "mi-clave-eks"
  public_key = file("${path.module}/mi-clave-eks.pub") # Path module no es una variable, es una variable especial de Terraform
}