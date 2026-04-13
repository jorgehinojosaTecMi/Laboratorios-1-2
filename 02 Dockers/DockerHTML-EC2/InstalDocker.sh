#!/bin/bash

# Actualizar sistema
sudo yum update -y

# Instalar Docker
sudo yum install -y docker

# Iniciar Docker
sudo systemctl start docker
sudo systemctl enable docker

# Permitir uso sin sudo
sudo usermod -aG docker ec2-user

# Ir al directorio del proyecto
cd /home/ec2-user/DockerHTML

# Construir imagen Docker
docker build -t mi-web .

# Ejecutar contenedor
docker run -d -p 80:80 mi-web