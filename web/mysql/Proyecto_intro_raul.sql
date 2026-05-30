CREATE DATABASE IF NOT EXISTS PetShop_Guatemala_319026235900;
USE PetShop_Guatemala_319026235900;


-- TABLAS PRINCIPALES


CREATE TABLE Categoria_319026235900 (
    id_categoria    INT          NOT NULL AUTO_INCREMENT,
    nombre          VARCHAR(100) NOT NULL,
    descripcion     VARCHAR(255),
    PRIMARY KEY (id_categoria)
);

CREATE TABLE Proveedor_319026235900 (
    id_proveedor    INT          NOT NULL AUTO_INCREMENT,
    nombre          VARCHAR(150) NOT NULL,
    telefono        VARCHAR(20),
    correo          VARCHAR(100),
    direccion       VARCHAR(255),
    PRIMARY KEY (id_proveedor)
);

CREATE TABLE Producto_319026235900 (
    id_producto     INT            NOT NULL AUTO_INCREMENT,
    nombre          VARCHAR(150)   NOT NULL,
    descripcion     VARCHAR(255),
    precio          DECIMAL(10,2)  NOT NULL,
    stock           INT            NOT NULL DEFAULT 0,
    id_categoria    INT            NOT NULL,
    id_proveedor    INT            NOT NULL,
    PRIMARY KEY (id_producto)
);

CREATE TABLE Tipo_Cliente_319026235900 (
    id_tipo         INT          NOT NULL AUTO_INCREMENT,
    nombre          VARCHAR(80)  NOT NULL,
    descuento       DECIMAL(5,2) NOT NULL DEFAULT 0.00,
    PRIMARY KEY (id_tipo)
);

CREATE TABLE Cliente_319026235900 (
    id_cliente      INT          NOT NULL AUTO_INCREMENT,
    nombre          VARCHAR(100) NOT NULL,
    apellido        VARCHAR(100) NOT NULL,
    correo          VARCHAR(100),
    telefono        VARCHAR(20),
    id_tipo         INT          NOT NULL,
    PRIMARY KEY (id_cliente)
);

CREATE TABLE Mascota_319026235900 (
    id_mascota      INT          NOT NULL AUTO_INCREMENT,
    nombre          VARCHAR(80)  NOT NULL,
    especie         VARCHAR(80)  NOT NULL,
    raza            VARCHAR(80),
    fecha_nacimiento DATE,
    id_cliente      INT          NOT NULL,
    PRIMARY KEY (id_mascota)
);

CREATE TABLE Empleado_319026235900 (
    id_empleado     INT          NOT NULL AUTO_INCREMENT,
    nombre          VARCHAR(100) NOT NULL,
    apellido        VARCHAR(100) NOT NULL,
    puesto          VARCHAR(80)  NOT NULL,
    salario         DECIMAL(10,2) NOT NULL,
    PRIMARY KEY (id_empleado)
);

CREATE TABLE Venta_319026235900 (
    id_venta        INT           NOT NULL AUTO_INCREMENT,
    fecha           DATE          NOT NULL,
    total           DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    id_cliente      INT           NOT NULL,
    id_empleado     INT           NOT NULL,
    PRIMARY KEY (id_venta)
);

CREATE TABLE Detalle_Venta_319026235900 (
    id_detalle      INT           NOT NULL AUTO_INCREMENT,
    cantidad        INT           NOT NULL,
    precio_unitario DECIMAL(10,2) NOT NULL,
    id_venta        INT           NOT NULL,
    id_producto     INT           NOT NULL,
    PRIMARY KEY (id_detalle)
);

-- LLAVES FORÁNEAS (ALTER TABLE - OBLIGATORIO)

ALTER TABLE Producto_319026235900
    ADD CONSTRAINT fk_producto_categoria
    FOREIGN KEY (id_categoria) REFERENCES Categoria_319026235900(id_categoria);

ALTER TABLE Producto_319026235900
    ADD CONSTRAINT fk_producto_proveedor
    FOREIGN KEY (id_proveedor) REFERENCES Proveedor_319026235900(id_proveedor);

ALTER TABLE Cliente_319026235900
    ADD CONSTRAINT fk_cliente_tipo
    FOREIGN KEY (id_tipo) REFERENCES Tipo_Cliente_319026235900(id_tipo);

ALTER TABLE Mascota_319026235900
    ADD CONSTRAINT fk_mascota_cliente
    FOREIGN KEY (id_cliente) REFERENCES Cliente_319026235900(id_cliente);

ALTER TABLE Venta_319026235900
    ADD CONSTRAINT fk_venta_cliente
    FOREIGN KEY (id_cliente) REFERENCES Cliente_319026235900(id_cliente);

ALTER TABLE Venta_319026235900
    ADD CONSTRAINT fk_venta_empleado
    FOREIGN KEY (id_empleado) REFERENCES Empleado_319026235900(id_empleado);

ALTER TABLE Detalle_Venta_319026235900
    ADD CONSTRAINT fk_detalle_venta
    FOREIGN KEY (id_venta) REFERENCES Venta_319026235900(id_venta);

ALTER TABLE Detalle_Venta_319026235900
    ADD CONSTRAINT fk_detalle_producto
    FOREIGN KEY (id_producto) REFERENCES Producto_319026235900(id_producto);
