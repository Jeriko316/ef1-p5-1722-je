provider "aws" {
  region = "us-east-1"
}

//crear security gruup
resource "aws_security_group" "sg-instancia1" {
    description = "security-group"
    name = "sg-instancias"
    vpc_id = "vpc-09c664feeb8b1e968"
    
    ingress  {
        protocol = "SSH"
        to_port = 22
        from_port = 22
        cidr_blocks = "[ 0.0.0.0/0]"
    }   

    ingress  {
        protocol = "TCP"
        to_port = 80
        from_port = 80
        cidr_blocks = "[ 0.0.0.0/0]"
    }   

    egress  {
        protocol = "TCP"
        to_port = "-1"
        cidr_blocks = "[ 0.0.0.0/0]"
    }

}


//crear instancias
resource "aws_instance" "isntancia-1" {
  instance_type = "t3.medium"
  ami = "ami-08e8e95eeec9f95a7"
  key_name = "mi-primera-llave-je"

security_groups = [ aws_security_group.sg-instancia1.id ]

  user_data =  <<EOF
        dnf update -y
        dnf install -y httpd
        systemctl enable --now httpd
        cat > /var/www/html/index.html
        git clone https://github.com/usuario/repositorio.git /tmp/aplicacion 
    EOF

  tags = {
    name="instancias-1"
  }

}


resource "aws_instance" "isntancia-2" {
  instance_type = "t3.medium"
  ami = "ami-08e8e95eeec9f95a7"
  key_name = "mi-primera-llave-je"

    security_groups = [ aws_security_group.sg-instancia1.id ]
    user_data =  <<EOF
        dnf update -y
        dnf install -y httpd
        systemctl enable --now httpd
        cat > /var/www/html/index.html
        git clone https://github.com/usuario/repositorio.git /tmp/aplicacion 
    EOF

  tags = {
    name="instancias-2"
  }

}


resource "aws_instance" "isntancia-3" {
  instance_type = "t3.medium"
  ami = "ami-08e8e95eeec9f95a7"
  key_name = "mi-primera-llave-je"

    security_groups = [ aws_security_group.sg-instancia1.id ]

   user_data =  <<EOF
        dnf update -y
        dnf install -y httpd
        systemctl enable --now httpd
        cat > /var/www/html/index.html
        git clone https://github.com/usuario/repositorio.git /tmp/aplicacion 
    EOF
  
  tags = {
    name="instancias-3"
  }

}

