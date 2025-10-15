-- ROLES

INSERT INTO roles (name)
VALUES ('ADMIN'), ('REPOSTEADOR'), ('USUARIO PREMIUM');

SELECT * FROM roles;


-- USERS

INSERT INTO users (id, name, email, password, role_id)
VALUES (DEFAULT, 'PEDRO PEREZ', 'pp@gmail.com', md5('calvesegura'), NULL);

INSERT INTO users (id, name, email, password, role_id)
VALUES (DEFAULT, 'DUVAN DIAZ', 'dd@gmail.com', md5('calvesegura2'), NULL);

INSERT INTO users (id, name, email, password, role_id)
VALUES (DEFAULT, 'ALEJANDRO ALMADA', 'aa@gmail.com', md5('calvesegura3'), NULL);

SELECT * FROM users;


-- PERMISSIONS

INSERT INTO permissions (module)
VALUES ('PAISES'), ('CIUDADES');

SELECT * FROM permissions


-- PERMISSION_ROLE

INSERT INTO permission_role (permission_id, role_id)
VALUES (1,1), (1,2), (2,2);

SELECT p.id, p.module, r.id, r.name 
FROM permission_role AS pr
    INNER JOIN permissions AS p ON pr.permission_id = p.id
    INNER JOIN roles AS r ON pr.role_id = r.id;