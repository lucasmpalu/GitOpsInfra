resource "aws_security_group" "public_nodes" {
  name        = "${var.project_name}-${var.environment}-public-nodes-sg"
  description = "SG para nodos públicos"
  vpc_id      = aws_vpc.main.id

  ingress {
    description = "SSH desde mi IP"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["179.223.203.255/32"]
  }

  ingress {
    description = "HTTP"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "HTTPS"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${var.project_name}-${var.environment}-public-nodes-sg"
  }
}

resource "aws_security_group" "private_nodes" {
  name        = "${var.project_name}-${var.environment}-private-nodes-sg"
  description = "SG para nodos privados"
  vpc_id      = aws_vpc.main.id

  ingress {
    description     = "Tráfico interno desde nodos públicos"
    from_port       = 0
    to_port         = 65535
    protocol        = "tcp"
    security_groups = [aws_security_group.public_nodes.id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${var.project_name}-${var.environment}-private-nodes-sg"
  }
}
