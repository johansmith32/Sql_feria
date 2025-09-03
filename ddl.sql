CREATE DATABASE Feria;
USE DATABASE;
CREATE TABLE Feria (
    id_feria INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(150) NOT NULL,
    ciudad VARCHAR(100) NOT NULL,
    fecha_inicio DATE NOT NULL,
    fecha_fin DATE NOT NULL
);
CREATE TABLE Institucion (
    id_institucion INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(150) NOT NULL
);
CREATE TABLE Tipo_Visita (
    id_tipo INT PRIMARY KEY AUTO_INCREMENT,
    id_feria INT NOT NULL,
    nombre VARCHAR(100) NOT NULL,
    descripcion TEXT,
    precio DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (id_feria) REFERENCES Feria(id_feria)
);
CREATE TABLE Rol_Personal (
    id_rol INT PRIMARY KEY AUTO_INCREMENT,
    id_feria INT NOT NULL,
    nombre VARCHAR(100) NOT NULL,
    descripcion TEXT,
    FOREIGN KEY (id_feria) REFERENCES Feria(id_feria)
);
CREATE TABLE Personal (
    id_personal INT PRIMARY KEY AUTO_INCREMENT,
    id_feria INT NOT NULL,
    nombre VARCHAR(100) NOT NULL,
    contacto VARCHAR(100),
    id_rol INT NOT NULL,
    FOREIGN KEY (id_feria) REFERENCES Feria(id_feria),
    FOREIGN KEY (id_rol) REFERENCES Rol_Personal(id_rol)
);
CREATE TABLE Charlas (
    id_charla INT PRIMARY KEY AUTO_INCREMENT,
    id_feria INT NOT NULL,
    id_personal INT NOT NULL, 
    duracion INT NOT NULL, 
    tematica VARCHAR(100) NOT NULL,
    cantidad_limite INT NOT NULL,
    patrocinador INT NULL,
    FOREIGN KEY (id_feria) REFERENCES Feria(id_feria),
    FOREIGN KEY (id_personal) REFERENCES Personal(id_personal),
    FOREIGN KEY (patrocinador) REFERENCES Institucion(id_institucion)
);
CREATE TABLE Visitante (
    id_visitante INT PRIMARY KEY AUTO_INCREMENT,
    id_feria INT NOT NULL,
    nombre VARCHAR(100) NOT NULL,
    contacto VARCHAR(100),
    id_tipo INT NOT NULL,
    FOREIGN KEY (id_feria) REFERENCES Feria(id_feria),
    FOREIGN KEY (id_tipo) REFERENCES Tipo_Visita(id_tipo)
);
CREATE TABLE Pabellones (
    id_pabellon INT PRIMARY KEY AUTO_INCREMENT,
    id_feria INT NOT NULL,
    nombre VARCHAR(100) NOT NULL,
    tematica VARCHAR(100) NOT NULL,
    cantidad_limite INT NOT NULL, 
    FOREIGN KEY (id_feria) REFERENCES Feria(id_feria)
);
CREATE TABLE Stands (
    id_stand INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    id_institucion INT NOT NULL,
    id_personal INT NOT NULL, 
    id_pabellon INT NOT NULL,
    FOREIGN KEY (id_institucion) REFERENCES Institucion(id_institucion),
    FOREIGN KEY (id_personal) REFERENCES Personal(id_personal),
    FOREIGN KEY (id_pabellon) REFERENCES Pabellones(id_pabellon)
);
CREATE TABLE Productos (
    id_producto INT PRIMARY KEY AUTO_INCREMENT,
    id_feria INT NOT NULL,
    id_institucion INT NOT NULL,
    nombre VARCHAR(100) NOT NULL,
    descripcion TEXT,
    FOREIGN KEY (id_feria) REFERENCES Feria(id_feria),
    FOREIGN KEY (id_institucion) REFERENCES Institucion(id_institucion)
);
CREATE TABLE Producto_Responsable (
    Id_responsable INT NOT NULL,
    id_producto INT,
    id_personal INT,
    FOREIGN KEY (id_producto) REFERENCES Productos(id_producto),
    FOREIGN KEY (id_personal) REFERENCES Personal(id_personal)
);
CREATE TABLE Exhibicion (
    id_exhibicion INT PRIMARY KEY AUTO_INCREMENT,
    id_producto INT NOT NULL,
    id_stand INT NOT NULL,
    FOREIGN KEY (id_producto) REFERENCES Productos(id_producto),
    FOREIGN KEY (id_stand) REFERENCES Stands(id_stand)
);
CREATE TABLE Asistencias (
    id_asistencia INT PRIMARY KEY AUTO_INCREMENT,
    id_feria INT NOT NULL,
    id_visitante INT NOT NULL,
    id_charla INT NOT NULL,
    FOREIGN KEY (id_feria) REFERENCES Feria(id_feria),
    FOREIGN KEY (id_visitante) REFERENCES Visitante(id_visitante),
    FOREIGN KEY (id_charla) REFERENCES Charlas(id_charla)
);

ALTER TABLE Feria CHANGE COLUMN nombre nombre_feria VARCHAR(150) NOT NULL;
ALTER TABLE Institucion CHANGE COLUMN nombre nombre_institucion VARCHAR(150) NOT NULL;
ALTER TABLE Tipo_Visita CHANGE COLUMN nombre nombre_visita VARCHAR(100) NOT NULL;
ALTER TABLE Rol_Personal CHANGE COLUMN nombre nombre_rol VARCHAR(100) NOT NULL;
ALTER TABLE Personal CHANGE COLUMN nombre nombre_personal VARCHAR(100) NOT NULL;
ALTER TABLE Charlas CHANGE COLUMN tematica tema VARCHAR(100) NOT NULL;
ALTER TABLE Visitante CHANGE COLUMN nombre nombre_visitante VARCHAR(100) NOT NULL;
ALTER TABLE Pabellones CHANGE COLUMN nombre nombre_pabellon VARCHAR(100) NOT NULL;
ALTER TABLE Stands CHANGE COLUMN nombre nombre_stand VARCHAR(100) NOT NULL;
ALTER TABLE Productos CHANGE COLUMN nombre nombre_producto VARCHAR(100) NOT NULL;
ALTER TABLE Producto_Responsable DROP COLUMN id_responsable;
ALTER TABLE Exhibicion DROP COLUMN id_exhibicion;
ALTER TABLE Asistencias DROP COLUMN id_asistencia;