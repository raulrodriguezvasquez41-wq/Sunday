USE PetShop_Guatemala_319026235900;

-- INSERTS (mínimo 5 por tabla)

-- Categoria_319026235900
INSERT INTO Categoria_319026235900 (nombre, descripcion) VALUES
    ('Alimento',        'Comida y snacks para mascotas'),
    ('Juguete',         'Juguetes y accesorios de entretenimiento'),
    ('Higiene',         'Shampoos, cepillos y productos de limpieza'),
    ('Medicamento',     'Vitaminas, antiparasitarios y medicamentos'),
    ('Accesorio',       'Correas, collares, camas y más');

-- Proveedor_319026235900
INSERT INTO Proveedor_319026235900 (nombre, telefono, correo, direccion) VALUES
    ('Distribuidora PetMax',   '22001100', 'ventas@petmax.gt',    'Zona 10, Guatemala'),
    ('AnimalCare S.A.',        '23456789', 'info@animalcare.gt',  'Zona 4, Guatemala'),
    ('VetSupply Guatemala',    '24567890', 'pedidos@vetsupply.gt','Zona 1, Guatemala'),
    ('NutriPet Express',       '25678901', 'nutri@nutripet.gt',   'Zona 15, Guatemala'),
    ('MegaMascota',            '26789012', 'mega@megamascot.gt', 'Zona 12, Guatemala');

-- Tipo_Cliente_319026235900
INSERT INTO Tipo_Cliente_319026235900 (nombre, descuento) VALUES
    ('Regular',     0.00),
    ('Frecuente',   5.00),
    ('Premium',    10.00),
    ('Mayorista',  15.00),
    ('Empleado',   20.00);

-- Cliente_319026235900
INSERT INTO Cliente_319026235900 (nombre, apellido, correo, telefono, id_tipo) VALUES
    ('Ana',      'López',    'ana.lopez@gmail.com',    '55001100', 1),
    ('Carlos',   'Méndez',   'carlos.m@gmail.com',     '55002200', 2),
    ('Sofía',    'García',   'sofia.g@gmail.com',      '55003300', 3),
    ('Diego',    'Rodríguez','diego.r@hotmail.com',    '55004400', 1),
    ('Valeria',  'Soto',     'valeria.s@gmail.com',    '55005500', 2),
    ('Marcos',   'Juárez',   'marcos.j@gmail.com',     '55006600', 4),
    ('Lucía',    'Herrera',  'lucia.h@yahoo.com',      '55007700', 3);

-- Mascota_319026235900
INSERT INTO Mascota_319026235900 (nombre, especie, raza, fecha_nacimiento, id_cliente) VALUES
    ('Max',     'Perro', 'Labrador',        '2020-03-15', 1),
    ('Luna',    'Gato',  'Persa',           '2021-07-22', 2),
    ('Rocky',   'Perro', 'Bulldog',         '2019-11-05', 3),
    ('Mia',     'Gato',  'Siamés',          '2022-01-10', 4),
    ('Coco',    'Perro', 'Golden Retriever', '2020-08-30', 5),
    ('Nemo',    'Pez',   'Betta',           '2023-04-01', 6),
    ('Piolín',  'Ave',   'Canario',         '2021-12-12', 7);

-- Empleado_319026235900
INSERT INTO Empleado_319026235900 (nombre, apellido, puesto, salario) VALUES
    ('Roberto',  'Castillo',  'Gerente',          5500.00),
    ('María',    'Fuentes',   'Vendedor',         3200.00),
    ('José',     'Alvarado',  'Veterinario',      4800.00),
    ('Karina',   'Torres',    'Cajero',           2900.00),
    ('Pablo',    'Nájera',    'Bodeguero',        2700.00);

-- Producto_319026235900
INSERT INTO Producto_319026235900 (nombre, descripcion, precio, stock, id_categoria, id_proveedor) VALUES
    ('Croquetas Pro Perro 5kg',   'Alimento balanceado para perros adultos',  180.00, 50, 1, 1),
    ('Croquetas Gato Senior 3kg', 'Alimento para gatos mayores de 7 años',    150.00, 40, 1, 4),
    ('Juguete Kong Rojo',         'Juguete resistente rellenable',             85.00, 30, 2, 2),
    ('Shampoo Antipulgas 500ml',  'Shampoo con permetrina al 0.1%',            60.00, 60, 3, 3),
    ('Collar Antipulgas Perro',   'Collar con acción repelente 8 meses',       95.00, 45, 4, 3),
    ('Cama Ortopédica Grande',    'Cama de espuma viscoelástica para perros', 320.00, 15, 5, 5),
    ('Cepillo Slicker Gato',      'Cepillo de cerdas finas para gatos',        45.00, 55, 3, 2),
    ('Vitaminas Caninas 60 tabs', 'Suplemento vitamínico para perros',         110.00, 35, 4, 4),
    ('Comedero Acero Inox.',      'Comedero antideslizante 1.5 litros',         55.00, 70, 5, 1),
    ('Correa Retráctil 5m',       'Correa extensible hasta 5 metros',          130.00, 25, 5, 5);

-- Venta_319026235900
INSERT INTO Venta_319026235900 (fecha, total, id_cliente, id_empleado) VALUES
    ('2026-04-10', 265.00, 1, 2),
    ('2026-04-15', 150.00, 2, 4),
    ('2026-04-20', 430.00, 3, 2),
    ('2026-05-01', 110.00, 4, 4),
    ('2026-05-10', 375.00, 5, 2),
    ('2026-05-15', 600.00, 6, 2),
    ('2026-05-20', 190.00, 7, 4);

-- Detalle_Venta_319026235900
INSERT INTO Detalle_Venta_319026235900 (cantidad, precio_unitario, id_venta, id_producto) VALUES
    (1, 180.00, 1, 1),
    (1,  85.00, 1, 3),
    (1, 150.00, 2, 2),
    (1, 320.00, 3, 6),
    (1, 110.00, 3, 8),
    (1, 110.00, 4, 8),
    (2, 130.00, 5, 10),
    (1, 115.00, 5, 4),
    (3, 180.00, 6, 1),
    (1,  60.00, 7, 4),
    (3,  45.00, 7, 7);

-- UPDATE (3 ejemplos con WHERE)

-- 1. Aumentar el precio de los alimentos un 8%
UPDATE Producto_319026235900
SET precio = precio * 1.08
WHERE id_categoria = 1;

-- 2. Actualizar el descuento del tipo Premium a 12%
UPDATE Tipo_Cliente_319026235900
SET descuento = 12.00
WHERE nombre = 'Premium';

-- 3. Cambiar el teléfono de un cliente específico
UPDATE Cliente_319026235900
SET telefono = '55009999'
WHERE id_cliente = 3;

-- DELETE (3 ejemplos con WHERE)

-- 1. Eliminar productos sin stock
DELETE FROM Producto_319026235900
WHERE stock = 0;

-- 2. Eliminar ventas anteriores al año 2025 (históricas)
DELETE FROM Venta_319026235900
WHERE YEAR(fecha) < 2025;

-- 3. Eliminar proveedor con correo específico (ya no opera)
DELETE FROM Proveedor_319026235900
WHERE correo = 'mega@megamascot.gt';

-- SELECT con funciones de agregación y GROUP BY (5 consultas)

-- 1. Total de ventas y monto acumulado por empleado
SELECT 
    e.nombre,
    e.apellido,
    COUNT(v.id_venta)    AS total_ventas,
    SUM(v.total)         AS monto_total,
    AVG(v.total)         AS promedio_venta
FROM Empleado_319026235900 e
JOIN Venta_319026235900 v ON v.id_empleado = e.id_empleado
GROUP BY e.id_empleado, e.nombre, e.apellido;

-- 2. Producto más caro y más barato por categoría
SELECT 
    c.nombre             AS categoria,
    MAX(p.precio)        AS precio_maximo,
    MIN(p.precio)        AS precio_minimo,
    AVG(p.precio)        AS precio_promedio,
    COUNT(p.id_producto) AS cantidad_productos
FROM Categoria_319026235900 c
JOIN Producto_319026235900 p ON p.id_categoria = c.id_categoria
GROUP BY c.id_categoria, c.nombre;

-- 3. Cantidad de mascotas por especie
SELECT 
    especie,
    COUNT(id_mascota) AS total_mascotas
FROM Mascota_319026235900
GROUP BY especie
ORDER BY total_mascotas DESC;

-- 4. Total comprado por cada cliente (tipo de cliente incluido)
SELECT 
    c.nombre,
    c.apellido,
    t.nombre             AS tipo_cliente,
    COUNT(v.id_venta)    AS compras_realizadas,
    SUM(v.total)         AS total_gastado,
    MAX(v.total)         AS compra_maxima
FROM Cliente_319026235900 c
JOIN Tipo_Cliente_319026235900 t ON t.id_tipo = c.id_tipo
JOIN Venta_319026235900 v       ON v.id_cliente = c.id_cliente
GROUP BY c.id_cliente, c.nombre, c.apellido, t.nombre;

-- 5. Productos más vendidos (cantidad total vendida)
SELECT 
    p.nombre             AS producto,
    SUM(d.cantidad)      AS unidades_vendidas,
    SUM(d.cantidad * d.precio_unitario) AS ingreso_generado,
    COUNT(d.id_detalle)  AS veces_en_ventas
FROM Producto_319026235900 p
JOIN Detalle_Venta_319026235900 d ON d.id_producto = p.id_producto
GROUP BY p.id_producto, p.nombre
ORDER BY unidades_vendidas DESC;
