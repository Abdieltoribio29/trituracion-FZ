# trituracion-FZ

Sistema web **NEXTRA – Módulo de Trituración de Materiales** de Farmazona.

## Funciones
- Órdenes de Trabajo.
- Registro de suministros, muestras, bolsas, pesos y fotografías.
- Conciliación automática.
- PDF A4 oficial con logo Farmazona.
- Histórico de Trituraciones con visor PDF.
- Roles Auxiliar y Administrador.
- Gestión de usuarios.
- Regeneración del formato PDF histórico conservando versiones anteriores.

## Tecnología
- PHP 8.3
- MySQL / MariaDB
- JavaScript, HTML y CSS
- Dompdf vía Composer

## Despliegue en Railway
Este repositorio incluye un Dockerfile preparado para Railway.

El sistema reconoce automáticamente:
- MYSQLHOST
- MYSQLPORT
- MYSQLDATABASE
- MYSQLUSER
- MYSQLPASSWORD

También acepta DB_HOST, DB_PORT, DB_NAME, DB_USER y DB_PASSWORD, o DATABASE_URL.

La base se inicializa automáticamente mediante schema.sql cuando está vacía.

### Almacenamiento persistente
Para conservar fotografías y PDFs entre despliegues, monte un volumen y configure:

NEXTRA_STORAGE_PATH=/data/nextra

## Seguridad
No suba archivos .env ni contraseñas reales al repositorio. Cambie las credenciales iniciales antes de usar el sistema en producción.
