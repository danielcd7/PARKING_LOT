DROP DATABASE IF EXISTS parking_lot;

CREATE DATABASE parking_lot CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE parking_lot;


CREATE TABLE TipoDocumento (
    id_tipo_documento INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL UNIQUE,
    abreviatura VARCHAR(10) NOT NULL,
    estado ENUM('activo', 'inactivo') DEFAULT 'activo'
) ENGINE=InnoDB;

CREATE TABLE TipoUsuario (
    id_tipo_usuario INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL UNIQUE,
    descripcion TEXT,
    estado ENUM('activo', 'inactivo') DEFAULT 'activo'
) ENGINE=InnoDB;

CREATE TABLE Usuario (
    id_usuario INT AUTO_INCREMENT PRIMARY KEY,
    id_tipo_documento INT NOT NULL,
    numero_documento VARCHAR(20) NOT NULL UNIQUE,
    nombre_completo VARCHAR(200) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    celular VARCHAR(20) NOT NULL,
    fotografia VARCHAR(255),
    id_tipo_usuario INT NOT NULL,
    contrasena VARCHAR(255),
    estado ENUM('activo', 'inactivo') DEFAULT 'activo',
    fecha_registro DATETIME DEFAULT CURRENT_TIMESTAMP,
    fecha_actualizacion DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (id_tipo_documento) REFERENCES TipoDocumento(id_tipo_documento),
    FOREIGN KEY (id_tipo_usuario) REFERENCES TipoUsuario(id_tipo_usuario),
    INDEX idx_numero_documento (numero_documento),
    INDEX idx_email (email)
) ENGINE=InnoDB;

CREATE TABLE Marca (
    id_marca INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL UNIQUE,
    estado ENUM('activo', 'inactivo') DEFAULT 'activo'
) ENGINE=InnoDB;

CREATE TABLE Vehiculo (
    id_vehiculo INT AUTO_INCREMENT PRIMARY KEY,
    placa VARCHAR(10) NOT NULL UNIQUE,
    color VARCHAR(30) NOT NULL,
    id_marca INT NOT NULL,
    modelo VARCHAR(50) NOT NULL,
    id_propietario INT NOT NULL,
    fecha_registro DATETIME DEFAULT CURRENT_TIMESTAMP,
    fecha_actualizacion DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    estado ENUM('activo', 'inactivo') DEFAULT 'activo',
    FOREIGN KEY (id_marca) REFERENCES Marca(id_marca),
    FOREIGN KEY (id_propietario) REFERENCES Usuario(id_usuario),
    INDEX idx_placa (placa),
    INDEX idx_propietario (id_propietario)
) ENGINE=InnoDB;

CREATE TABLE RestriccionPlaca (
    id_restriccion INT AUTO_INCREMENT PRIMARY KEY,
    dia_semana ENUM('Lunes', 'Martes', 'Miércoles', 'Jueves', 'Viernes', 'Sábado', 'Domingo') NOT NULL,
    ultimo_digito_placa CHAR(1) NOT NULL,
    descripcion VARCHAR(200),
    estado ENUM('activo', 'inactivo') DEFAULT 'activo',
    UNIQUE KEY unique_restriccion (dia_semana, ultimo_digito_placa)
) ENGINE=InnoDB;

CREATE TABLE PuertaAcceso (
    id_puerta INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL UNIQUE,
    ubicacion VARCHAR(100),
    estado ENUM('activo', 'inactivo') DEFAULT 'activo'
) ENGINE=InnoDB;

CREATE TABLE Entrada (
    id_entrada INT AUTO_INCREMENT PRIMARY KEY,
    id_vehiculo INT NOT NULL,
    id_puerta INT NOT NULL,
    fecha_entrada DATE NOT NULL,
    hora_entrada TIME NOT NULL,
    fecha_hora_entrada DATETIME NOT NULL,
    id_operador INT NOT NULL,
    observaciones TEXT,
    FOREIGN KEY (id_vehiculo) REFERENCES Vehiculo(id_vehiculo),
    FOREIGN KEY (id_puerta) REFERENCES PuertaAcceso(id_puerta),
    FOREIGN KEY (id_operador) REFERENCES Usuario(id_usuario),
    INDEX idx_fecha_entrada (fecha_entrada),
    INDEX idx_vehiculo_entrada (id_vehiculo),
    INDEX idx_fecha_hora_entrada (fecha_hora_entrada)
) ENGINE=InnoDB;

CREATE TABLE Salida (
    id_salida INT AUTO_INCREMENT PRIMARY KEY,
    id_entrada INT NOT NULL,
    id_vehiculo INT NOT NULL,
    id_puerta INT NOT NULL,
    fecha_salida DATE NOT NULL,
    hora_salida TIME NOT NULL,
    fecha_hora_salida DATETIME NOT NULL,
    tiempo_permanencia TIME,
    id_operador INT NOT NULL,
    observaciones TEXT,
    FOREIGN KEY (id_entrada) REFERENCES Entrada(id_entrada),
    FOREIGN KEY (id_vehiculo) REFERENCES Vehiculo(id_vehiculo),
    FOREIGN KEY (id_puerta) REFERENCES PuertaAcceso(id_puerta),
    FOREIGN KEY (id_operador) REFERENCES Usuario(id_usuario),
    INDEX idx_fecha_salida (fecha_salida),
    INDEX idx_vehiculo_salida (id_vehiculo),
    INDEX idx_fecha_hora_salida (fecha_hora_salida)
) ENGINE=InnoDB;

CREATE TABLE TipoIncidencia (
    id_tipo_incidencia INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL UNIQUE,
    descripcion TEXT,
    estado ENUM('activo', 'inactivo') DEFAULT 'activo'
) ENGINE=InnoDB;

CREATE TABLE Incidencia (
    id_incidencia INT AUTO_INCREMENT PRIMARY KEY,
    codigo_incidencia VARCHAR(20) NOT NULL UNIQUE,
    id_vehiculo INT NOT NULL,
    id_tipo_incidencia INT NOT NULL,
    fecha_incidencia DATE NOT NULL,
    hora_incidencia TIME NOT NULL,
    fecha_hora_incidencia DATETIME NOT NULL,
    descripcion TEXT,
    id_usuario_reporta INT NOT NULL,
    estado ENUM('reportada', 'en_proceso', 'resuelta', 'cerrada') DEFAULT 'reportada',
    FOREIGN KEY (id_vehiculo) REFERENCES Vehiculo(id_vehiculo),
    FOREIGN KEY (id_tipo_incidencia) REFERENCES TipoIncidencia(id_tipo_incidencia),
    FOREIGN KEY (id_usuario_reporta) REFERENCES Usuario(id_usuario),
    INDEX idx_fecha_incidencia (fecha_incidencia),
    INDEX idx_vehiculo_incidencia (id_vehiculo)
) ENGINE=InnoDB;

CREATE TABLE Area (
    id_area INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL UNIQUE,
    piso_nivel VARCHAR(20) NOT NULL,
    descripcion TEXT,
    estado ENUM('activo', 'inactivo') DEFAULT 'activo'
) ENGINE=InnoDB;

CREATE TABLE TipoCelda (
    id_tipo_celda INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(30) NOT NULL UNIQUE,
    descripcion VARCHAR(100),
    estado ENUM('activo', 'inactivo') DEFAULT 'activo'
) ENGINE=InnoDB;

CREATE TABLE Celda (
    id_celda INT AUTO_INCREMENT PRIMARY KEY,
    codigo_celda VARCHAR(20) NOT NULL UNIQUE,
    id_area INT NOT NULL,
    id_tipo_celda INT NOT NULL,
    estado ENUM('disponible', 'ocupado', 'mantenimiento', 'reservado') DEFAULT 'disponible',
    FOREIGN KEY (id_area) REFERENCES Area(id_area),
    FOREIGN KEY (id_tipo_celda) REFERENCES TipoCelda(id_tipo_celda),
    INDEX idx_estado_celda (estado),
    INDEX idx_area_celda (id_area)
) ENGINE=InnoDB;

CREATE TABLE OcupacionCelda (
    id_ocupacion INT AUTO_INCREMENT PRIMARY KEY,
    id_celda INT NOT NULL,
    id_vehiculo INT NOT NULL,
    id_entrada INT NOT NULL,
    fecha_hora_inicio DATETIME NOT NULL,
    fecha_hora_fin DATETIME,
    estado ENUM('activo', 'finalizado') DEFAULT 'activo',
    FOREIGN KEY (id_celda) REFERENCES Celda(id_celda),
    FOREIGN KEY (id_vehiculo) REFERENCES Vehiculo(id_vehiculo),
    FOREIGN KEY (id_entrada) REFERENCES Entrada(id_entrada),
    INDEX idx_celda_ocupacion (id_celda),
    INDEX idx_vehiculo_ocupacion (id_vehiculo),
    INDEX idx_fecha_inicio (fecha_hora_inicio),
    INDEX idx_fecha_fin (fecha_hora_fin)
) ENGINE=InnoDB;

INSERT INTO TipoDocumento (nombre, abreviatura, estado) VALUES
('Cédula de Ciudadanía', 'CC', 'activo'),
('Cédula de Extranjería', 'CE', 'activo'),
('Pasaporte', 'PA', 'activo'),
('Tarjeta de Identidad', 'TI', 'activo'),
('NIT', 'NIT', 'activo');

INSERT INTO TipoUsuario (nombre, descripcion, estado) VALUES
('Administrador', 'Usuario con permisos completos del sistema', 'activo'),
('Operador', 'Usuario encargado de operaciones diarias', 'activo'),
('Usuario', 'Usuario final del parqueadero', 'activo');

INSERT INTO Usuario (id_tipo_documento, numero_documento, nombre_completo, email, celular, fotografia, id_tipo_usuario, contrasena, estado) VALUES
(1, '1000123456', 'Juan Carlos Pérez García', 'juan.perez@email.com', '3001234567', NULL, 1, 'admin123', 'activo'),
(1, '1000234567', 'María Fernanda López Ruiz', 'maria.lopez@email.com', '3002345678', NULL, 2, 'oper123', 'activo'),
(1, '1000345678', 'Carlos Alberto Gómez Díaz', 'carlos.gomez@email.com', '3003456789', NULL, 2, 'oper123', 'activo'),
(1, '1000456789', 'Ana Sofía Martínez Torres', 'ana.martinez@email.com', '3004567890', NULL, 3, NULL, 'activo'),
(1, '1000567890', 'Luis Miguel Rodríguez Sánchez', 'luis.rodriguez@email.com', '3005678901', NULL, 3, NULL, 'activo'),
(1, '1000678901', 'Laura Patricia Hernández Cruz', 'laura.hernandez@email.com', '3006789012', NULL, 3, NULL, 'activo'),
(1, '1000789012', 'Diego Alejandro Ramírez Ortiz', 'diego.ramirez@email.com', '3007890123', NULL, 3, NULL, 'activo'),
(1, '1000890123', 'Carolina Jiménez Vargas', 'carolina.jimenez@email.com', '3008901234', NULL, 3, NULL, 'activo'),
(1, '1000901234', 'Andrés Felipe Castro Mora', 'andres.castro@email.com', '3009012345', NULL, 3, NULL, 'activo'),
(1, '1001012345', 'Valentina Morales Gutiérrez', 'valentina.morales@email.com', '3010123456', NULL, 3, NULL, 'activo'),
(2, 'CE1234567', 'Roberto Méndez Silva', 'roberto.mendez@email.com', '3011234567', NULL, 3, NULL, 'activo'),
(1, '1001123456', 'Sandra Milena Rojas Peña', 'sandra.rojas@email.com', '3012345678', NULL, 3, NULL, 'activo'),
(1, '1001234567', 'Fernando Javier Suárez Villa', 'fernando.suarez@email.com', '3013456789', NULL, 3, NULL, 'activo'),
(1, '1001345678', 'Claudia Patricia Vargas León', 'claudia.vargas@email.com', '3014567890', NULL, 3, NULL, 'activo'),
(1, '1001456789', 'Oscar Mauricio Delgado Ríos', 'oscar.delgado@email.com', '3015678901', NULL, 3, NULL, 'activo'),
(1, '1001567890', 'Paola Andrea Medina Castro', 'paola.medina@email.com', '3016789012', NULL, 3, NULL, 'activo'),
(1, '1001678901', 'Jorge Enrique Salazar Mejía', 'jorge.salazar@email.com', '3017890123', NULL, 3, NULL, 'activo'),
(1, '1001789012', 'Marcela Fernández Duarte', 'marcela.fernandez@email.com', '3018901234', NULL, 3, NULL, 'activo'),
(1, '1001890123', 'Ricardo Andrés Parra Cardona', 'ricardo.parra@email.com', '3019012345', NULL, 3, NULL, 'activo'),
(1, '1001901234', 'Natalia Castaño Murillo', 'natalia.castano@email.com', '3020123456', NULL, 3, NULL, 'activo'),
(1, '1002012345', 'Sebastián Torres Aguilar', 'sebastian.torres@email.com', '3021234567', NULL, 2, 'oper123', 'activo'),
(1, '1002123456', 'Daniela Restrepo Giraldo', 'daniela.restrepo@email.com', '3022345678', NULL, 3, NULL, 'activo');
INSERT INTO Marca (nombre, estado) VALUES
('Toyota', 'activo'),
('Chevrolet', 'activo'),
('Renault', 'activo'),
('Mazda', 'activo'),
('Nissan', 'activo'),
('Honda', 'activo'),
('Suzuki', 'activo'),
('KIA', 'activo'),
('Hyundai', 'activo'),
('BMW', 'activo'),
('Mercedes-Benz', 'activo'),
('Volkswagen', 'activo'),
('Ford', 'activo'),
('Yamaha', 'activo'),
('Kawasaki', 'activo');

INSERT INTO Vehiculo (placa, color, id_marca, modelo, id_propietario, estado) VALUES
('ABC123', 'Rojo', 1, 'Corolla 2020', 4, 'activo'),
('DEF456', 'Azul', 2, 'Spark GT 2019', 5, 'activo'),
('GHI789', 'Blanco', 3, 'Logan 2021', 6, 'activo'),
('JKL012', 'Negro', 4, 'CX-5 2022', 7, 'activo'),
('MNO345', 'Gris', 5, 'Sentra 2020', 8, 'activo'),
('PQR678', 'Plata', 6, 'Civic 2021', 9, 'activo'),
('STU901', 'Blanco', 7, 'Swift 2019', 10, 'activo'),
('VWX234', 'Rojo', 8, 'Sportage 2022', 11, 'activo'),
('YZA567', 'Azul', 9, 'Tucson 2021', 12, 'activo'),
('BCD890', 'Negro', 10, 'X1 2023', 13, 'activo'),
('EFG123', 'Gris', 1, 'RAV4 2022', 14, 'activo'),
('HIJ456', 'Blanco', 2, 'Cruze 2020', 15, 'activo'),
('KLM789', 'Rojo', 3, 'Duster 2021', 16, 'activo'),
('NOP012', 'Azul', 4, 'Mazda 3 2022', 17, 'activo'),
('QRS345', 'Negro', 5, 'Kicks 2021', 18, 'activo'),
('TUV678', 'Plata', 6, 'Accord 2020', 19, 'activo'),
('WXY901', 'Gris', 8, 'Picanto 2019', 20, 'activo'),
('ZAB234', 'Blanco', 9, 'Accent 2021', 21, 'activo'),
('CDE567', 'Rojo', 12, 'Jetta 2022', 22, 'activo'),
('FGH890', 'Azul', 13, 'Escape 2021', 4, 'activo'),
('IJK123', 'Negro', 1, 'Hilux 2023', 5, 'activo'),
('LMN456', 'Gris', 14, 'YZF-R3 2022', 6, 'activo');

INSERT INTO RestriccionPlaca (dia_semana, ultimo_digito_placa, descripcion, estado) VALUES
('Lunes', '1', 'Restricción pico y placa lunes', 'activo'),
('Lunes', '2', 'Restricción pico y placa lunes', 'activo'),
('Martes', '3', 'Restricción pico y placa martes', 'activo'),
('Martes', '4', 'Restricción pico y placa martes', 'activo'),
('Miércoles', '5', 'Restricción pico y placa miércoles', 'activo'),
('Miércoles', '6', 'Restricción pico y placa miércoles', 'activo'),
('Jueves', '7', 'Restricción pico y placa jueves', 'activo'),
('Jueves', '8', 'Restricción pico y placa jueves', 'activo'),
('Viernes', '9', 'Restricción pico y placa viernes', 'activo'),
('Viernes', '0', 'Restricción pico y placa viernes', 'activo');

INSERT INTO PuertaAcceso (nombre, ubicacion, estado) VALUES
('Puerta Principal Norte', 'Entrada principal costado norte', 'activo'),
('Puerta Principal Sur', 'Entrada principal costado sur', 'activo'),
('Puerta Lateral Este', 'Acceso lateral oriente', 'activo'),
('Puerta Lateral Oeste', 'Acceso lateral occidente', 'activo'),
('Puerta VIP', 'Acceso especial para visitantes', 'activo');

INSERT INTO Entrada (id_vehiculo, id_puerta, fecha_entrada, hora_entrada, fecha_hora_entrada, id_operador, observaciones) VALUES
(1, 1, '2025-01-15', '08:30:00', '2025-01-15 08:30:00', 2, 'Entrada normal'),
(2, 2, '2025-01-15', '09:00:00', '2025-01-15 09:00:00', 3, 'Entrada normal'),
(3, 1, '2025-01-15', '09:15:00', '2025-01-15 09:15:00', 2, 'Entrada normal'),
(4, 3, '2025-01-15', '10:00:00', '2025-01-15 10:00:00', 3, 'Entrada normal'),
(5, 2, '2025-01-15', '10:30:00', '2025-01-15 10:30:00', 2, 'Entrada normal'),
(6, 1, '2025-01-16', '08:00:00', '2025-01-16 08:00:00', 2, 'Entrada temprana'),
(7, 2, '2025-01-16', '08:45:00', '2025-01-16 08:45:00', 3, 'Entrada normal'),
(8, 1, '2025-01-16', '09:30:00', '2025-01-16 09:30:00', 2, 'Entrada normal'),
(9, 3, '2025-01-16', '10:15:00', '2025-01-16 10:15:00', 3, 'Entrada normal'),
(10, 2, '2025-01-16', '11:00:00', '2025-01-16 11:00:00', 2, 'Entrada normal'),
(11, 1, '2025-01-17', '07:30:00', '2025-01-17 07:30:00', 2, 'Entrada temprana'),
(12, 2, '2025-01-17', '08:30:00', '2025-01-17 08:30:00', 3, 'Entrada normal'),
(13, 1, '2025-01-17', '09:00:00', '2025-01-17 09:00:00', 2, 'Entrada normal'),
(14, 3, '2025-01-17', '09:45:00', '2025-01-17 09:45:00', 3, 'Entrada normal'),
(15, 2, '2025-01-17', '10:30:00', '2025-01-17 10:30:00', 2, 'Entrada normal'),
(16, 1, '2025-01-18', '08:15:00', '2025-01-18 08:15:00', 2, 'Entrada normal'),
(17, 2, '2025-01-18', '09:00:00', '2025-01-18 09:00:00', 3, 'Entrada normal'),
(18, 1, '2025-01-18', '09:30:00', '2025-01-18 09:30:00', 2, 'Entrada normal'),
(19, 3, '2025-01-18', '10:00:00', '2025-01-18 10:00:00', 3, 'Entrada normal'),
(20, 2, '2025-01-18', '10:45:00', '2025-01-18 10:45:00', 2, 'Entrada normal'),
(1, 1, '2025-01-19', '08:00:00', '2025-01-19 08:00:00', 2, 'Entrada normal'),
(2, 2, '2025-01-19', '08:30:00', '2025-01-19 08:30:00', 3, 'Entrada normal');

INSERT INTO Salida (id_entrada, id_vehiculo, id_puerta, fecha_salida, hora_salida, fecha_hora_salida, tiempo_permanencia, id_operador, observaciones) VALUES
(1, 1, 1, '2025-01-15', '18:00:00', '2025-01-15 18:00:00', '09:30:00', 2, 'Salida normal'),
(2, 2, 2, '2025-01-15', '17:30:00', '2025-01-15 17:30:00', '08:30:00', 3, 'Salida normal'),
(3, 3, 1, '2025-01-15', '18:15:00', '2025-01-15 18:15:00', '09:00:00', 2, 'Salida normal'),
(4, 4, 3, '2025-01-15', '19:00:00', '2025-01-15 19:00:00', '09:00:00', 3, 'Salida normal'),
(5, 5, 2, '2025-01-15', '17:00:00', '2025-01-15 17:00:00', '06:30:00', 2, 'Salida temprana'),
(6, 6, 1, '2025-01-16', '17:00:00', '2025-01-16 17:00:00', '09:00:00', 2, 'Salida normal'),
(7, 7, 2, '2025-01-16', '17:45:00', '2025-01-16 17:45:00', '09:00:00', 3, 'Salida normal'),
(8, 8, 1, '2025-01-16', '18:30:00', '2025-01-16 18:30:00', '09:00:00', 2, 'Salida normal'),
(9, 9, 3, '2025-01-16', '19:15:00', '2025-01-16 19:15:00', '09:00:00', 3, 'Salida normal'),
(10, 10, 2, '2025-01-16', '20:00:00', '2025-01-16 20:00:00', '09:00:00', 2, 'Salida normal'),
(11, 11, 1, '2025-01-17', '16:30:00', '2025-01-17 16:30:00', '09:00:00', 2, 'Salida normal'),
(12, 12, 2, '2025-01-17', '17:30:00', '2025-01-17 17:30:00', '09:00:00', 3, 'Salida normal'),
(13, 13, 1, '2025-01-17', '18:00:00', '2025-01-17 18:00:00', '09:00:00', 2, 'Salida normal'),
(14, 14, 3, '2025-01-17', '18:45:00', '2025-01-17 18:45:00', '09:00:00', 3, 'Salida normal'),
(15, 15, 2, '2025-01-17', '19:30:00', '2025-01-17 19:30:00', '09:00:00', 2, 'Salida normal'),
(16, 16, 1, '2025-01-18', '17:15:00', '2025-01-18 17:15:00', '09:00:00', 2, 'Salida normal'),
(17, 17, 2, '2025-01-18', '18:00:00', '2025-01-18 18:00:00', '09:00:00', 3, 'Salida normal'),
(18, 18, 1, '2025-01-18', '18:30:00', '2025-01-18 18:30:00', '09:00:00', 2, 'Salida normal'),
(19, 19, 3, '2025-01-18', '19:00:00', '2025-01-18 19:00:00', '09:00:00', 3, 'Salida normal'),
(20, 20, 2, '2025-01-18', '19:45:00', '2025-01-18 19:45:00', '09:00:00', 2, 'Salida normal');

INSERT INTO TipoIncidencia (nombre, descripcion, estado) VALUES
('Rayón', 'Daño superficial en la pintura del vehículo', 'activo'),
('Choque', 'Colisión entre vehículos', 'activo'),
('Atropellamiento', 'Incidente con peatones', 'activo'),
('Golpe contra muro', 'Colisión del vehículo contra estructura', 'activo'),
('Robo', 'Sustracción de elementos del vehículo', 'activo'),
('Avería mecánica', 'Problemas técnicos del vehículo', 'activo');

INSERT INTO Incidencia (codigo_incidencia, id_vehiculo, id_tipo_incidencia, fecha_incidencia, hora_incidencia, fecha_hora_incidencia, descripcion, id_usuario_reporta, estado) VALUES
('INC-2025-001', 1, 1, '2025-01-15', '14:30:00', '2025-01-15 14:30:00', 'Rayón en puerta del conductor', 2, 'reportada'),
('INC-2025-002', 4, 2, '2025-01-15', '16:00:00', '2025-01-15 16:00:00', 'Choque leve en estacionamiento', 2, 'en_proceso'),
('INC-2025-003', 6, 4, '2025-01-16', '11:30:00', '2025-01-16 11:30:00', 'Golpe contra columna al retroceder', 3, 'reportada'),
('INC-2025-004', 8, 1, '2025-01-16', '15:45:00', '2025-01-16 15:45:00', 'Rayón en defensa trasera', 2, 'resuelta'),
('INC-2025-005', 10, 5, '2025-01-17', '09:00:00', '2025-01-17 09:00:00', 'Intento de robo de espejo', 2, 'reportada'),
('INC-2025-006', 2, 1, '2025-01-17', '13:20:00', '2025-01-17 13:20:00', 'Rayón en capó', 3, 'en_proceso'),
('INC-2025-007', 5, 4, '2025-01-17', '17:00:00', '2025-01-17 17:00:00', 'Golpe leve contra muro', 2, 'reportada'),
('INC-2025-008', 12, 2, '2025-01-18', '10:30:00', '2025-01-18 10:30:00', 'Choque al parquear', 3, 'en_proceso'),
('INC-2025-009', 14, 1, '2025-01-18', '14:15:00', '2025-01-18 14:15:00', 'Rayones múltiples lado derecho', 2, 'reportada'),
('INC-2025-010', 16, 6, '2025-01-18', '16:00:00', '2025-01-18 16:00:00', 'No enciende el motor', 3, 'resuelta'),
('INC-2025-011', 3, 1, '2025-01-19', '08:45:00', '2025-01-19 08:45:00', 'Rayón puerta trasera', 2, 'reportada'),
('INC-2025-012', 7, 4, '2025-01-19', '12:00:00', '2025-01-19 12:00:00', 'Golpe en parachoques delantero', 3, 'reportada'),
('INC-2025-013', 9, 1, '2025-01-19', '15:30:00', '2025-01-19 15:30:00', 'Rayón lateral profundo', 2, 'en_proceso'),
('INC-2025-014', 11, 2, '2025-01-20', '09:15:00', '2025-01-20 09:15:00', 'Choque menor con otro vehículo', 3, 'reportada'),
('INC-2025-015', 13, 4, '2025-01-20', '11:45:00', '2025-01-20 11:45:00', 'Golpe contra barrera', 2, 'reportada'),
('INC-2025-016', 15, 1, '2025-01-20', '14:00:00', '2025-01-20 14:00:00', 'Rayón en tapa de gasolina', 3, 'resuelta'),
('INC-2025-017', 17, 5, '2025-01-20', '16:30:00', '2025-01-20 16:30:00', 'Robo de tapas de rines', 2, 'reportada'),
('INC-2025-018', 19, 1, '2025-01-21', '08:00:00', '2025-01-21 08:00:00', 'Rayón en vidrio lateral', 3, 'reportada'),
('INC-2025-019', 20, 4, '2025-01-21', '10:30:00', '2025-01-21 10:30:00', 'Golpe al abrir puerta', 2, 'en_proceso'),
('INC-2025-020', 1, 2, '2025-01-21', '13:00:00', '2025-01-21 13:00:00', 'Choque leve al salir', 3, 'reportada');

INSERT INTO Area (nombre, piso_nivel, descripcion, estado) VALUES
('Zona A', 'Sótano 1', 'Primera área de estacionamiento subterráneo', 'activo'),
('Zona B', 'Sótano 1', 'Segunda área de estacionamiento subterráneo', 'activo'),
('Zona C', 'Sótano 2', 'Área de estacionamiento nivel 2', 'activo'),
('Zona D', 'Sótano 2', 'Área posterior nivel 2', 'activo'),
('Zona E', 'Piso 1', 'Área de estacionamiento piso 1', 'activo'),
('Zona F', 'Piso 1', 'Área VIP piso 1', 'activo'),
('Zona Motos', 'Sótano 1', 'Área exclusiva para motocicletas', 'activo');

INSERT INTO TipoCelda (nombre, descripcion, estado) VALUES
('Carro Estándar', 'Celda para vehículos tipo automóvil', 'activo'),
('Carro Grande', 'Celda para camionetas y vehículos grandes', 'activo'),
('Moto', 'Celda para motocicletas', 'activo'),
('Discapacitado', 'Celda especial para personas con discapacidad', 'activo');

INSERT INTO Celda (codigo_celda, id_area, id_tipo_celda, estado) VALUES
('A-001', 1, 1, 'disponible'),
('A-002', 1, 1, 'disponible'),
('A-003', 1, 1, 'disponible'),
('A-004', 1, 1, 'disponible'),
('A-005', 1, 1, 'disponible'),
('A-006', 1, 2, 'disponible'),
('A-007', 1, 2, 'disponible'),
('A-008', 1, 4, 'disponible'),
('B-001', 2, 1, 'disponible'),
('B-002', 2, 1, 'disponible'),
('B-003', 2, 1, 'disponible'),
('B-004', 2, 1, 'disponible'),
('B-005', 2, 1, 'disponible'),
('B-006', 2, 2, 'disponible'),
('B-007', 2, 2, 'disponible'),
('B-008', 2, 4, 'disponible'),
('C-001', 3, 1, 'disponible'),
('C-002', 3, 1, 'disponible'),
('C-003', 3, 1, 'disponible'),
('C-004', 3, 1, 'disponible'),
('C-005', 3, 1, 'disponible'),
('C-006', 3, 2, 'disponible'),
('C-007', 3, 2, 'disponible'),
('C-008', 3, 4, 'disponible'),
('D-001', 4, 1, 'disponible'),
('D-002', 4, 1, 'disponible'),
('D-003', 4, 1, 'disponible'),
('D-004', 4, 1, 'disponible'),
('D-005', 4, 1, 'disponible'),
('D-006', 4, 2, 'disponible'),
('D-007', 4, 2, 'disponible'),
('D-008', 4, 4, 'disponible'),
('E-001', 5, 1, 'disponible'),
('E-002', 5, 1, 'disponible'),
('E-003', 5, 1, 'disponible'),
('E-004', 5, 1, 'disponible'),
('E-005', 5, 2, 'disponible'),
('E-006', 5, 2, 'disponible'),
('F-001', 6, 1, 'disponible'),
('F-002', 6, 1, 'disponible'),
('F-003', 6, 2, 'disponible'),
('F-004', 6, 2, 'disponible'),
('M-001', 7, 3, 'disponible'),
('M-002', 7, 3, 'disponible'),
('M-003', 7, 3, 'disponible'),
('M-004', 7, 3, 'disponible'),
('M-005', 7, 3, 'disponible'),
('M-006', 7, 3, 'disponible'),
('M-007', 7, 3, 'disponible'),
('M-008', 7, 3, 'disponible');

INSERT INTO OcupacionCelda (id_celda, id_vehiculo, id_entrada, fecha_hora_inicio, fecha_hora_fin, estado) VALUES
(1, 1, 1, '2025-01-15 08:30:00', '2025-01-15 18:00:00', 'finalizado'),
(2, 2, 2, '2025-01-15 09:00:00', '2025-01-15 17:30:00', 'finalizado'),
(3, 3, 3, '2025-01-15 09:15:00', '2025-01-15 18:15:00', 'finalizado'),
(4, 4, 4, '2025-01-15 10:00:00', '2025-01-15 19:00:00', 'finalizado'),
(5, 5, 5, '2025-01-15 10:30:00', '2025-01-15 17:00:00', 'finalizado'),
(1, 6, 6, '2025-01-16 08:00:00', '2025-01-16 17:00:00', 'finalizado'),
(2, 7, 7, '2025-01-16 08:45:00', '2025-01-16 17:45:00', 'finalizado'),
(3, 8, 8, '2025-01-16 09:30:00', '2025-01-16 18:30:00', 'finalizado'),
(4, 9, 9, '2025-01-16 10:15:00', '2025-01-16 19:15:00', 'finalizado'),
(5, 10, 10, '2025-01-16 11:00:00', '2025-01-16 20:00:00', 'finalizado'),
(1, 11, 11, '2025-01-17 07:30:00', '2025-01-17 16:30:00', 'finalizado'),
(2, 12, 12, '2025-01-17 08:30:00', '2025-01-17 17:30:00', 'finalizado'),
(3, 13, 13, '2025-01-17 09:00:00', '2025-01-17 18:00:00', 'finalizado'),
(4, 14, 14, '2025-01-17 09:45:00', '2025-01-17 18:45:00', 'finalizado'),
(5, 15, 15, '2025-01-17 10:30:00', '2025-01-17 19:30:00', 'finalizado'),
(1, 16, 16, '2025-01-18 08:15:00', '2025-01-18 17:15:00', 'finalizado'),
(2, 17, 17, '2025-01-18 09:00:00', '2025-01-18 18:00:00', 'finalizado'),
(3, 18, 18, '2025-01-18 09:30:00', '2025-01-18 18:30:00', 'finalizado'),
(4, 19, 19, '2025-01-18 10:00:00', '2025-01-18 19:00:00', 'finalizado'),
(5, 20, 20, '2025-01-18 10:45:00', '2025-01-18 19:45:00', 'finalizado'),
(1, 1, 21, '2025-01-19 08:00:00', NULL, 'activo'),
(2, 2, 22, '2025-01-19 08:30:00', NULL, 'activo');

