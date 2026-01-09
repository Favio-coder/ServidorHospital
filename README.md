# 🏥 Hospital Backend  
### FastAPI + MariaDB + Docker

Backend para un sistema hospitalario desarrollado con **FastAPI** y **MariaDB**, completamente dockerizado.  
El objetivo del proyecto es permitir que **cualquier desarrollador** pueda levantar el servidor y la base de datos **con un solo comando**, sin configuraciones manuales.

---

## 🚀 Características principales

- API REST con FastAPI
- Base de datos MariaDB inicializada automáticamente
- Datos de prueba incluidos
- Persistencia de datos con Docker Volumes
- Orquestación con Docker Compose
- Pensado para trabajo colaborativo y despliegue futuro

---

## 🧱 Tecnologías utilizadas

- Python 3.12
- FastAPI
- Uvicorn
- MariaDB 10.11
- Docker
- Docker Compose
- Linux

---

## 📁 Estructura del proyecto
proyeccionSocial/
├── app/ # Código fuente FastAPI
│ └── main.py
├── database/
│ └── database.sql # Script SQL (tablas + datos + permisos)
├── Dockerfile # Imagen del backend
├── docker-compose.yml # Backend + Base de datos
├── requirements.txt # Dependencias Python
├── .env.example # Variables de entorno de ejemplo
└── README.md

## ⚙️ Requisitos previos

Asegúrate de tener instalado:

- Docker  
- Docker Compose  

Verifica con:
```bash
docker --version
docker compose version

# Clonar el repositorio
git clone https://github.com/tu-usuario/ServidorHospital.git
cd ServidorHospital

# Crear archivo de variables de entorno
cp .env.example .env

# Variables de entorno requeridas (editar .env si es necesario)
# DB_HOST=mariadb
# DB_PORT=3306
# DB_NAME=hospitaldb
# DB_USER=SUPERVISOR
# DB_PASSWORD=solicitarAdmin

# Construir y levantar el backend FastAPI + MariaDB
docker compose up --build

# La API estará disponible en:
# http://localhost:8000


# Para detener los contenedores sin borrar datos:
# docker compose down

# Para detener y eliminar contenedores + base de datos:
# docker compose down -v


