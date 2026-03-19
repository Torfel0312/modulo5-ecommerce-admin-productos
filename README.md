# Módulo 5 – E-commerce (Admin de Productos)

Proyecto JEE con **JSP + Servlets + DAO + JDBC + MVC** para administración de productos, alineado con la guía del módulo 5. Incluye listado, búsqueda, filtro por categoría, creación, edición y eliminación de productos, con validaciones, mensajes visibles en interfaz y despliegue en Tomcat. Este enfoque responde al propósito y requisitos técnicos/funcionales descritos en la guía. fileciteturn2file0

## Enlace al repositorio público de GitHub

Debes colocar aquí tu URL pública del repositorio una vez lo crees:

```md
Repositorio: https://github.com/Torfel0312/modulo5-ecommerce-admin-productos
```

Ese enlace también es el que te pedirán en la entrega, porque la guía exige un `README.md` con enlace al repositorio público, instrucciones, script SQL, rutas y pasos de despliegue. fileciteturn2file0

## Tecnologías

- Java 11
- Maven
- JSP + JSTL + EL
- Servlets
- JDBC + DAO
- MySQL / MariaDB
- Apache Tomcat 9
- Bootstrap 5

## Estructura MVC

- **Modelo:** `model/` con `Product` y `Category`
- **DAO:** `dao/` con acceso a datos seguro usando `PreparedStatement`
- **Controlador:** `controller/AdminProductServlet`
- **Vista:** JSPs en `WEB-INF/views/admin/products`

## Funcionalidades implementadas

- Listado de productos
- Búsqueda por nombre
- Filtro por categoría
- Formulario para crear productos
- Formulario para editar productos con precarga
- Eliminación con confirmación
- Validaciones de campos obligatorios y precio mayor a 0
- Mensajes de éxito y error
- Flujo `POST/Redirect/GET`

## Rutas principales

- `GET /admin/products`
- `GET /admin/products/new`
- `POST /admin/products`
- `GET /admin/products/edit?id=...`
- `POST /admin/products/update`
- `POST /admin/products/delete`

## Base de datos

Ejecuta el script:

```sql
sql/schema_and_seed.sql
```

## Configuración de conexión

Edita los datos de conexión en:

```java
src/main/java/com/ecommerce/util/DBConnection.java
```

Parámetros por defecto:

- URL: `jdbc:mysql://localhost:3306/ecommerce_m5?useSSL=false&serverTimezone=UTC`
- Usuario: `root`
- Password: `1234`

## Despliegue paso a paso

1. Crear la base de datos ejecutando el script SQL.
2. Ajustar credenciales JDBC en `DBConnection.java`.
3. Compilar el proyecto:

```bash
mvn clean package
```

4. Se generará el WAR en:

```bash
target/modulo5-ecommerce-admin-productos.war
```

5. Copiar el WAR a la carpeta `webapps` de Tomcat.
6. Iniciar Tomcat.
7. Acceder a:

```bash
http://localhost:8080/modulo5-ecommerce-admin-productos/admin/products
```

## Capturas incluidas

En la carpeta `screenshots/` se adjuntan capturas profesionales de:

- listado de productos
- formulario de creación/edición

## GitHub: dónde indicar el repositorio

Debes indicarlo en dos lugares:

1. En este `README.md`, en la sección **Enlace al repositorio público de GitHub**.
2. En la plataforma de entrega, si te pide pegar el link del repositorio.

## Paso a paso para subir a GitHub

### 1. Configurar identidad de Git

```bash
git config --global user.name "Torfel0312"
git config --global user.email "felipe.torresp@gmail.com"
```

### 2. Inicializar repositorio

Ubícate dentro de la carpeta del proyecto y ejecuta:

```bash
git init
```

### 3. Agregar archivos

```bash
git add .
```

### 4. Crear primer commit

```bash
git commit -m "feat: proyecto ecommerce modulo 5 con admin de productos MVC"
```

### 5. Crear repositorio en GitHub

Nombre sugerido:

```bash
modulo5-ecommerce-admin-productos
```

### 6. Vincular remoto

```bash
git remote add origin https://github.com/Torfel0312/modulo5-ecommerce-admin-productos.git
```

### 7. Cambiar a rama main

```bash
git branch -M main
```

### 8. Subir al repositorio

```bash
git push -u origin main
```

## Commits recomendados

```bash
git add .
git commit -m "feat: estructura base maven y configuracion web"

git add .
git commit -m "feat: entidades modelo y capa DAO"

git add .
git commit -m "feat: servlet admin products con validaciones"

git add .
git commit -m "feat: vistas jsp con jstl y bootstrap"

git add .
git commit -m "docs: agrega readme, sql y capturas de evidencia"
```

## Nota final

La guía exige ZIP único, README claro, SQL probado, despliegue en Tomcat y repositorio público enlazado desde el README. Este proyecto quedó organizado para cumplir con esa estructura. fileciteturn2file0
