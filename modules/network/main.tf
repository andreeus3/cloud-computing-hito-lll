resource "aws_vpc" "main" {
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true
  tags = {
    Name = var.vpc_name
  }

}

resource "aws_subnet" "public" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = var.public_subnet_cidr
  availability_zone       = var.availability_zone
  map_public_ip_on_launch = true
  tags = {
    Name = "mibus-public-subnet"
  }
}

resource "aws_subnet" "private" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = var.private_subnet_cidr
  availability_zone       = var.availability_zone
  map_public_ip_on_launch = false
  tags = {
    Name = "mibus-private-subnet"
  }
}

resource "aws_internet_gateway" "main" {
  vpc_id = aws_vpc.main.id
  tags = {
    Name = "mibus-igw"
  }
}

resource "aws_route_table" "public" {
  vpc_id = aws_vpc.main.id
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.main.id
  }
  tags = {
    Name = "mibus-public-rt"
  }
}

resource "aws_route_table" "private" {
  vpc_id = aws_vpc.main.id
  tags = {
    Name = "mibus-private-rt"
  }
}

resource "aws_route_table_association" "public" {
  subnet_id      = aws_subnet.public.id
  route_table_id = aws_route_table.public.id
}

resource "aws_route_table_association" "private" {
  subnet_id      = aws_subnet.private.id
  route_table_id = aws_route_table.private.id
}

resource "aws_route_table_association" "private_secondary" {
  subnet_id      = aws_subnet.private_secondary.id
  route_table_id = aws_route_table.private.id
}

resource "aws_security_group" "bus" {
  name        = "mibus-bus-sg"
  description = "Security group for bus"
  vpc_id      = aws_vpc.main.id
  tags = {
    Name = "mibus-bus-sg"
  }
}

resource "aws_security_group" "user" {
  name        = "mibus-user-sg"
  description = "Security group for user"
  vpc_id      = aws_vpc.main.id
  tags = {
    Name = "mibus-user-sg"
  }
}

resource "aws_security_group" "persistence" {
  name        = "mibus-persistence-sg"
  description = "Security group for persistence"
  vpc_id      = aws_vpc.main.id
  tags = {
    Name = "mibus-persistence-sg"
  }
}


#BusService

resource "aws_vpc_security_group_ingress_rule" "bus_http" {
  security_group_id = aws_security_group.bus.id
  description       = "Allow access to BusService"
  cidr_ipv4         = var.allowed_client_cidr
  ip_protocol       = "tcp"
  from_port         = 8081
  to_port           = 8081
}

#UserService

resource "aws_vpc_security_group_ingress_rule" "user_http" {
  security_group_id = aws_security_group.user.id
  description       = "Allow access to UserService"
  cidr_ipv4         = var.allowed_client_cidr #Autoriza el trafico procedente de un rango de IPv4
  ip_protocol       = "tcp"
  from_port         = 8091
  to_port           = 8091
}

#Postgresql

resource "aws_vpc_security_group_ingress_rule" "Postgres_from_bus" {
  security_group_id            = aws_security_group.persistence.id
  description                  = "Allow PostgreSQL access from BusService"
  referenced_security_group_id = aws_security_group.bus.id
  ip_protocol                  = "tcp"
  from_port                    = 5432
  to_port                      = 5432
}

resource "aws_vpc_security_group_ingress_rule" "Postgres_from_user" {
  security_group_id            = aws_security_group.persistence.id
  description                  = "Allow PostgreSQL access from UserService"
  referenced_security_group_id = aws_security_group.user.id
  ip_protocol                  = "tcp"
  from_port                    = 5432 #Puerto inicial correspondido
  to_port                      = 5432 #Puerto fina correspondido
}

#Configuracion de egress, encargado de conectarse con internet y descargar dependencias, imagenes, etc

resource "aws_vpc_security_group_egress_rule" "bus_outbound" {
  security_group_id = aws_security_group.bus.id
  description       = "Allow outbound traffic from BusService"
  cidr_ipv4         = "0.0.0.0/0" #Permitiendo el trafico saliente de IPv4 desde los microservicios
  ip_protocol       = "-1"
}

resource "aws_vpc_security_group_egress_rule" "user_outbound" {
  security_group_id = aws_security_group.user.id
  description       = "Allow outbound traffic from UserService"
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1" #el -1 indica que permite todos los protocolos (tcp, udp, ICMP)
}

#PostgreSQL no necesita egress porque es un stateful, puede responder las conexiones entrantes sin una regla de salida

#Capa de subredprivada para la BBDD

resource "aws_subnet" "private_secondary" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = var.secondary_private_subnet_cidr
  availability_zone       = var.secondary_availability_zone
  map_public_ip_on_launch = false
  tags = {
    Name = "mibus-private-subnet-secondary"
  }
}