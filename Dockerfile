# 🐳 Imagen base Ubuntu con SSH
FROM ubuntu:22.04

# 📦 Instalar dependencias
RUN apt-get update && \
    apt-get install -y \
    openssh-server \
    python3 \
    python3-pip \
    sudo \
    curl \
    vim && \
    apt-get clean

# 👤 Crear usuario ansible con permisos sudo
RUN useradd -m -s /bin/bash ansible && \
    echo "ansible:ansible123" | chpasswd && \
    echo "ansible ALL=(ALL) NOPASSWD:ALL" >> /etc/sudoers

# 🔑 Configurar SSH
RUN mkdir /var/run/sshd && \
    sed -i 's/#PermitRootLogin prohibit-password/PermitRootLogin yes/' /etc/ssh/sshd_config && \
    sed -i 's/#PasswordAuthentication yes/PasswordAuthentication yes/' /etc/ssh/sshd_config

# 🚪 Exponer puerto SSH
EXPOSE 22

# 🚀 Iniciar servicio SSH
CMD ["/usr/sbin/sshd", "-D"]