\# 🐳 Ansible + Docker Lab - Automatización de Servidor Web



!\[Docker](https://img.shields.io/badge/Docker-2496ED?style=for-the-badge\&logo=docker\&logoColor=white)

!\[Ansible](https://img.shields.io/badge/Ansible-EE0000?style=for-the-badge\&logo=ansible\&logoColor=white)

!\[Apache](https://img.shields.io/badge/Apache-D22128?style=for-the-badge\&logo=apache\&logoColor=white)



\## 📖 Descripción



Proyecto de laboratorio que automatiza la configuración de un servidor web Apache usando \*\*Ansible\*\* dentro de un contenedor \*\*Docker\*\*.



\## 🎯 Objetivos



✅ Crear un entorno de prueba con Docker  

✅ Automatizar la instalación de Apache con Ansible  

✅ Desplegar un sitio web personalizado  

✅ Practicar Infrastructure as Code (IaC)



\## 📁 Estructura del Proyecto

```

ansible-docker-lab/

├── 📄 Dockerfile           # Imagen con SSH habilitado

├── 📄 docker-compose.yml   # Orquestación del contenedor

├── 📄 inventory.ini        # Inventario de Ansible

├── 📄 playbook.yml         # Playbook de automatización

├── 📄 README.md           

└── 📂 site/

&nbsp;   └── index.html          # Sitio web personalizado

```



\## 🛠️ Requisitos Previos



\- Docker Desktop instalado

\- Docker Compose instalado

\- Ansible instalado (versión 2.9+)



\### Instalación de requisitos:



\*\*Linux/Ubuntu:\*\*

```bash

\# Docker

curl -fsSL https://get.docker.com -o get-docker.sh

sudo sh get-docker.sh



\# Ansible

sudo apt update

sudo apt install ansible -y

```



\*\*macOS:\*\*

```bash

\# Docker Desktop desde https://www.docker.com/products/docker-desktop



\# Ansible

brew install ansible

```



\*\*Windows:\*\*

\- Docker Desktop: https://www.docker.com/products/docker-desktop

\- Ansible: Usar WSL2 con Ubuntu



\## 🚀 Instrucciones de Uso



\### 1️⃣ Levantar el contenedor Docker

```bash

\# Construir y levantar el contenedor

docker-compose up -d



\# Verificar que esté corriendo

docker ps

```



Deberías ver algo como:

```

CONTAINER ID   IMAGE              STATUS         PORTS

abc123def456   ansible-docker...  Up 10 seconds  0.0.0.0:2222->22/tcp, 0.0.0.0:8080->80/tcp

```



\### 2️⃣ Ejecutar el Playbook de Ansible

```bash

\# Verificar conectividad

ansible -i inventory.ini webservers -m ping



\# Ejecutar el playbook

ansible-playbook -i inventory.ini playbook.yml

```



\### 3️⃣ Verificar el despliegue



Abre tu navegador en:

```

http://localhost:8080

```



¡Deberías ver tu página web personalizada! 🎉



\## 📝 Comandos Útiles

```bash

\# Ver logs del contenedor

docker logs ansible-webserver



\# Acceder al contenedor

docker exec -it ansible-webserver bash



\# Detener el contenedor

docker-compose down



\# Reiniciar el laboratorio

docker-compose restart



\# Ver estado de Apache dentro del contenedor

docker exec ansible-webserver systemctl status apache2

```



\## 🔍 Troubleshooting



\*\*Problema:\*\* El contenedor no inicia

```bash

\# Ver logs detallados

docker-compose logs



\# Reconstruir la imagen

docker-compose build --no-cache

docker-compose up -d

```



\*\*Problema:\*\* Ansible no puede conectarse

```bash

\# Verificar que el puerto SSH esté expuesto

docker port ansible-webserver



\# Probar conexión manual

ssh ansible@localhost -p 2222

\# Password: ansible123

```



\*\*Problema:\*\* Apache no responde

```bash

\# Entrar al contenedor y verificar

docker exec -it ansible-webserver bash

systemctl status apache2

curl localhost

```



\## 🎓 Lo que aprenderás



\- ✅ Crear entornos de desarrollo con Docker

\- ✅ Escribir playbooks de Ansible

\- ✅ Automatizar configuración de servidores

\- ✅ Gestionar inventarios de hosts

\- ✅ Desplegar aplicaciones web

\- ✅ Conceptos de DevOps e IaC

