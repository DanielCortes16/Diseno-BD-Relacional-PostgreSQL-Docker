# Diseño de base de datos relacional con buenas prácticas (PostgreSQL + Docker)

## Descripción del proyecto

Este proyecto presenta el diseño, modelado y construcción de una base de datos relacional optimizada mediante técnicas de **normalización** y **buenas prácticas** en el uso de **PostgreSQL** dentro de un entorno **Docker**.  
El caso práctico se centra en la gestión de **estaciones de servicio y precios de combustibles** a nivel global.

---

## Objetivo

Diseñar una base de datos relacional que cumpla con los siguientes criterios:
- Eliminar datos redundantes para ahorrar espacio.  
- Garantizar la integridad y consistencia de la información.  
- Ofrecer acceso estructurado y escalable a los datos.  

---

## Etapas del diseño

1. **Análisis de requisitos**  
   - Entrevista con usuarios.  
   - Revisión de formularios y sistemas existentes.  

2. **Identificación de entidades**  
   - Explícitas: Estación de servicios, Combustible, Usuarios, Puntajes, Histórico.  
   - Implícitas: Roles, Permisos, Ciudades, Países, Precio por combustible.

3. **Organización de los datos en tablas**  
   - Definición de campos, claves primarias y relaciones.  

4. **Normalización**  
   - Aplicación de 1FN, 2FN y 3FN para eliminar redundancias.

---

# Problema.

Se requiere un sistema que permita almacenar la información de los precios del combustible en las diferentes estaciones de servicio del mundo.

Este sistema permitirá a las personas conocer cuáles son las estaciones de servicio con el precio de combustible más económico en el momento.

Los usuarios se registrarán en el sistema con su email y password, y podrán crear las estaciones de servicio, colocar su ubicación, nombre y los precios de los diferentes combustibles.

Desde la aplicación los usuarios podrán ver las estaciones de servicios cercanas con información de los precios de los combustibles ofrecidos.

Para incentivar el uso de la aplicación, los usuarios obtendrán puntajes que podrán redimir en las diferentes estaciones de servicio para comprar combustible.

Se guardara el histórico de los registros realizados por los usuarios. Creación, cambio de precios, etc.

---

## Modelo entidad–relación

![Modelo Entidad-Relación](entidad–relación.png)

---

## Modelo relacional

![Modelo Relacional](relacional.png)

### Tablas principales

- **roles**
- **users**
- **permissions**
- **permission_roles** (relación N:M)
- **fuels**
- **countries**
- **cities**
- **service_stations**
- **prices**

Cada tabla implementa **restricciones de clave primaria (PK)**, **única (UK)** y **foráneas (FK)** para asegurar la integridad referencial.

---

## Normalización de la base de datos

### Primera Forma Normal (1FN)
- Elimina grupos repetitivos.  
- Cada campo contiene un solo valor atómico.  

### Segunda Forma Normal (2FN)
- Cada campo depende completamente de la clave primaria.  
- Se eliminan dependencias parciales.

### Tercera Forma Normal (3FN)
- Se eliminan dependencias transitivas entre columnas no clave.  
- Mejora la integridad y evita redundancia.

---

## Creación de la base de datos en PostgreSQL

### 1. Crear contenedor PostgreSQL con Docker

```bash
docker run --name postgresed -e POSTGRES_PASSWORD=123456789 -p 5432:5432 -v pg_data:/var/lib/postgresql/data --network pgnet --restart unless-stopped -d postgres:16
```

### 2. Crear usuario y base de datos

```sql
CREATE USER edwork PASSWORD 'edwork';
CREATE DATABASE edwork OWNER edwork;
```

### 3. Conexión desde VS Code o pgAdmin
| Parámetro | Valor |
|------------|--------|
| Host | `localhost` |
| Port | `5432` |
| Database | `postgres` |
| User | `postgres` |
| Password | `123456789` |

---

## Creación de tablas (scripts SQL)

Ejemplo de creación de tabla:

```sql
CREATE TABLE roles (
    id SERIAL NOT NULL,
    name VARCHAR(50) NOT NULL,
    active BOOLEAN NOT NULL DEFAULT TRUE,
    CONSTRAINT roles_id_pk PRIMARY KEY (id),
    CONSTRAINT roles_name_uk UNIQUE (name)
);

COMMENT ON TABLE roles IS 'Roles son los perfiles de los usuarios';
```

Se incluyen también las tablas:
- `users`
- `permissions`
- `permission_role`
- `fuels`
- `countries`
- `cities`
- `service_stations`
- `prices`

Cada tabla aplica convenciones de nombres en **inglés y plural**, siguiendo buenas prácticas de diseño.

---

## Backup de la base de datos

Ejecutar dentro del contenedor Docker:

```bash
docker exec -t postgresed pg_dump -U postgres -d edwork > backup_edwork_20251010.sql
```

---

## Inserción de datos de prueba

```sql
-- Roles
INSERT INTO roles (name)
VALUES ('ADMIN'), ('REPOSTEADOR'), ('USUARIO PREMIUM');

-- Usuarios
INSERT INTO users (name, email, password)
VALUES ('PEDRO PEREZ', 'pp@gmail.com', md5('calvesegura'));

-- Permisos
INSERT INTO permissions (module)
VALUES ('PAISES'), ('CIUDADES');
```

---

## Buenas prácticas aplicadas

- Uso de nombres de tablas y columnas **en inglés y plural**.  
- Definición explícita de **PK, FK y UK**.  
- Aplicación de **comentarios SQL (COMMENT)** para documentar el esquema.  
- Implementación de **integridad referencial estricta** (`ON UPDATE RESTRICT`, `ON DELETE RESTRICT`).  
- Normalización hasta **3FN**.  
- Uso de **Docker** para entornos reproducibles.

---

## Conclusión

Este proyecto ejemplifica cómo diseñar, documentar y desplegar una base de datos relacional profesional siguiendo estándares de la industria, aplicando normalización y automatización con Docker y PostgreSQL.
