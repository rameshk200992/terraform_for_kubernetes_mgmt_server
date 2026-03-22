resource "aws_security_group" "sg" {

  name        = "kubernetes_sg"
  description = "Security group for Kubernetes cluster"
  vpc_id      = aws_vpc.kubernetes_vpc.id
  # Inbound - allow everything
  ingress {
    description = "Allow all inbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1" # -1 means ALL protocols
    cidr_blocks = [var.security_cidr_block]
  }

  # Outbound - allow everything
  egress {
    description = "Allow all outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = [var.security_cidr_block]
  }

  tags = {
    Name = "allow all traffic"
  }

}