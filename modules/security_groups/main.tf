resource "aws_security_group" "feb_sg" {
  name        = "${local.cluster_name}-feb-sg"
  description = "Security group for EKS cluster"
  vpc_id      = var.vpc_id

  tags = {
    Name        = "${local.cluster_name}-feb-sg"
    Environment = var.environment
    Terraform   = "true"
  }
  
}

resource "aws_security_group_rule" "feb_sg_ingress" {
  description       = "Allow inbound ingress traffic from eks"
  security_group_id = aws_security_group.feb_sg.id
  type              = "ingress"
  from_port         = 0
  to_port           = 0
  protocol          = "-1"
  cidr_blocks       = var.cidr_blocks
}

resource "aws_security_group_rule" "feb_sg_egress" {
  description       = "Allow outbound egress traffic"
  security_group_id = aws_security_group.feb_sg.id
  type              = "egress"
  from_port         = 0
  to_port           = 0
  protocol          = "-1"
  cidr_blocks       = ["0.0.0.0/0"]
}