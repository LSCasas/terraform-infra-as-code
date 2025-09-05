resource "aws_route53_zone" "primary" {
  name = "edteam.com"
}

resource "aws_instance" "web" {
  count         = var.servers
  ami           = "ami-0c02fb55956c7d316"
  instance_type = "t3.micro"

  tags = {
    Name = "${var.server_name}-${count.index}"
  }
}

resource "aws_route53_record" "www" {
  count   = var.servers
  zone_id = aws_route53_zone.primary.zone_id
  name    = "${var.server_name}-${count.index}"
  type    = "A"
  ttl     = 300
  records = [aws_instance.web[count.index].public_ip]
}
