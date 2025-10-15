-- Creamos un nuevo usuario y una nueva base de datos.


CREATE USER edwork PASSWORD 'edwork';

CREATE DATABASE edwork OWNER edwork;


-- Hacemos la creación de tablas.
-- Usar los nombres de las tablas en ingles y plural BUENA PRACTICA.

-- ROLES

CREATE TABLE roles (
    id SERIAL NOT NULL,
    name VARCHAR(50) NOT NULL,
    active BOOLEAN NOT NULL DEFAULT TRUE,
    CONSTRAINT roles_id_pk PRIMARY KEY (id),
    CONSTRAINT roles_name_uk UNIQUE (name)
);

COMMENT ON TABLE roles IS 'Roles son los perfiles de los usuarios';


-- USERS

COMMENT ON TABLE roles IS 'Roles son los perfiles de los usuarios';

CREATE TABLE users (
    id SERIAL NOT NULL,
    name VARCHAR(100) NOT NULL,
    email VARVHAR(100) NOT NULL,
    password VARCHAR(256) NOT NULL,
    role_id INTEGER,
    CONSTRAINT users_id_pk PRIMARY KEY (id),
    CONSTRAINT users_email_uk UNIQUE (email),
    CONSTRAINT users_role_id_fk FOREIGN KEY (role_id)
        REFERENCES roles (id) ON UPDATE RESTRICT ON DELETE RESTRICT
);

COMMENT ON TABLE users IS 'Usuarios del sistema';


-- PERMISSION_ROLE

CREATE TABLE permission_role (
    id SERIAL PRIMARY KEY,
    permission_id INTEGER NOT NULL,
    role_id INTEGER NOT NULL,
    CONSTRAINT permission_role_permission_id_role_id_uk
        UNIQUE (permission_id, role_id),
    CONSTRAINT permission_role_permission_id_fk
        FOREIGN KEY (permission_id)
        REFERENCES permissions (id)
        ON UPDATE RESTRICT ON DELETE RESTRICT,
    CONSTRAINT permission_role_role_id_fk
        FOREIGN KEY (role_id)
        REFERENCES roles (id)
        ON UPDATE RESTRICT ON DELETE RESTRICT
);

COMMENT ON TABLE permission_role IS 'Tabla pivote muchos a muchos entre permissions y roles';



-- FUELS

CREATE TABLE fuels (
    id SERIAL NOT NULL,
    name VARCHAR(50) NOT NULL,
    CONSTRAINT fuels_id_pk PRIMARY KEY (id),
    CONSTRAINT fuels_name_uk UNIQUE (name)
);

COMMENT ON TABLE fuels IS 'Combustibles';


-- COUNTRIES

CREATE TABLE countries (
    id SERIAL NOT NULL,
    name VARCHAR(50) NOT NULL,
    CONSTRAINT countries_id_pk PRIMARY KEY (id),
    CONSTRAINT countries_name_uk UNIQUE (name)
);

COMMENT ON TABLE countries IS 'Ciudades';


-- CITIES

CREATE TABLE cities (
    id SERIAL NOT NULL,
    country_id INT NOT NULL,
    name VARCHAR(100) NOT NULL,
    CONSTRAINT cities_id_pk PRIMARY KEY (id),
    CONSTRAINT citis_country_id_fk FOREIGN KEY (country_id) REFERENCES countries(id) ON UPDATE RESTRICT ON DELETE RESTRICT
);

COMMENT ON TABLE cities IS 'ciudades';


-- SERVICE_STATION

CREATE TABLE service_stations (
    id SERIAl NOT NULL,
    name VARCHAR(100) NOT NULL,
    city_id INT NOT NULL,
    latitude NUMERIC(10,7) NOT NULL DEFAULT 0,
    longitude NUMERIC(10,7) NOT NULL DEFAULT 0,
    CONSTRAINT service_station_id_pk PRIMARY KEY (id),
    CONSTRAINT sevice_station_city_id_fk FOREIGN KEY (city_id) REFERENCES cities (id) ON UPDATE RESTRICT ON DELETE RESTRICT
);

COMMENT ON TABLE cities IS 'Estaciones de servicio';


-- PRICES

CREATE TABLE prices (
    id SERIAL NOT NULL,
    service_station_id INT NOT NULL,
    fuels_id INT NOT NULL,
    user_id INT NOT NULL,
    price NUMERIC(7, 2) NOT NULL DEFAULT 0,
    CONSTRAINT prices_id_pk PRIMARY KEY (id),
    CONSTRAINT prices_services_station_id_fk FOREIGN KEY (service_station_id) REFERENCES service_stations (id) ON UPDATE RESTRICT ON DELETE RESTRICT,
    CONSTRAINT prices_fuels_id_fk FOREIGN KEY (fuels_id) REFERENCES fuels (id) ON UPDATE RESTRICT ON DELETE RESTRICT,
    CONSTRAINT prices_user_id_fk FOREIGN KEY (user_id) REFERENCES users (id) ON UPDATE RESTRICT ON DELETE RESTRICT
);

COMMENT ON TABLE prices IS 'Histórico de precios cargados por usuarios';