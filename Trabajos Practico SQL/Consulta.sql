CREATE TABLE Documentos 
(cod_documento INT,
descripcion   VARCHAR(150) NOT NULL,
PRIMARY KEY (cod_documento))


CREATE TABLE oficinas
(cod_oficina INT,
cod_director INT,
descripcion   VARCHAR(150) NOT NULL,
PRIMARY KEY (cod_oficina))

INSERT INTO oficinas(cod_oficina, cod_director, descripcion)
VALUES
('1',NULL,'SUR'),
('2',NULL,'NORTE'),
('3',NULL,'ESTE'),
('4',NULL,'OESTE');

SELECT * FROM oficinas;


CREATE TABLE fabricantes 
(cod_fabricante INT,
razon_social VARCHAR(150)NOT NULL,
PRIMARY KEY (cod_fabricante))

INSERT INTO fabricantes (cod_fabricante, razon_social) 
VALUES
    (1, 'Tecnología Avanzada S.A.'),
    (2, 'Muebles del Norte S.R.L.'),
    (3, 'Electrodomésticos Global'),
    (4, 'Papelería y Oficina S.A.'),
    (5, 'Herramientas Industriales');


CREATE TABLE lista 
(cod_lista INT,
descripcion   VARCHAR(150) NOT NULL,
ganancia DECIMAL(5,2) NOT NULL, 
PRIMARY KEY (cod_lista))


CREATE TABLE empleados (
cod_empleado     INT PRIMARY KEY,
apellido         VARCHAR(50) NOT NULL,
nombre           VARCHAR(50) NOT NULL,
fecha_nacimiento DATE NOT NULL,
num_doc          VARCHAR(25) NOT NULL UNIQUE,
cod_jefe         INT NULL,
cod_oficina      INT NOT NULL,
cod_documento    INT NOT NULL,

CONSTRAINT fk_emp_jefe 
        FOREIGN KEY (cod_jefe) 
		  REFERENCES Empleados(cod_empleado),
    
CONSTRAINT fk_emp_oficina 
        FOREIGN KEY (cod_oficina)
		  REFERENCES Oficinas(cod_oficina),
    
    CONSTRAINT fk_emp_documento 
        FOREIGN KEY (cod_documento)
		  REFERENCES Documentos(cod_documento));


CREATE TABLE datos_contacto
(cod_empleado   INT PRIMARY KEY,
fecha_contrato DATE NOT NULL,
cuota          DECIMAL(12,2) NULL,
ventas         DECIMAL(12,2) NULL, 		  

CONSTRAINT fk_contrato_empleado
FOREIGN KEY (cod_empleado)
REFERENCES empleados (cod_empleado));


CREATE TABLE productos
(cod_producto      INT PRIMARY KEY,
descripcion       VARCHAR(150) NOT NULL,
precio            DECIMAL(12,2) NOT NULL,
cantidad_stock    INT NOT NULL DEFAULT 0,
punto_reposición  INT NOT NULL,
cod_fabricante    INT NOT NULL, 		  

CONSTRAINT fk_prod_fabricante
FOREIGN KEY (cod_fabricante)
REFERENCES fabricantes (cod_fabricante));

INSERT INTO productos(cod_producto, descripcion,
precio,cantidad_stock ,punto_reposición ,cod_fabricante)
VALUES
(1,'talco',2.5,25,5,1);		  


CREATE TABLE Precios 
(cod_producto INT NOT NULL,
cod_lista    INT NOT NULL,
precio       DECIMAL(12,2) NOT NULL,

PRIMARY KEY (cod_producto, cod_lista),

CONSTRAINT fk_precio_producto 
FOREIGN KEY (cod_producto)
REFERENCES Productos(cod_producto),
    
CONSTRAINT fk_precio_lista  
FOREIGN KEY (cod_lista)    
REFERENCES Lista(cod_lista));


CREATE TABLE Clientes 
(cod_cliente   INT PRIMARY KEY,
cod_lista     INT NOT NULL,
razón_social  VARCHAR(120) NOT NULL,

CONSTRAINT fk_cliente_lista 
FOREIGN KEY (cod_lista) 
REFERENCES Lista(cod_lista));


CREATE TABLE Pedidos 
(cod_pedido   INT PRIMARY KEY,
fecha_pedido DATE NOT NULL,
cod_empleado INT NOT NULL,
cod_cliente  INT NOT NULL,

CONSTRAINT fk_pedido_empleado 
FOREIGN KEY (cod_empleado) 
REFERENCES Empleados(cod_empleado),

CONSTRAINT fk_pedido_cliente  
FOREIGN KEY (cod_cliente)  
REFERENCES Clientes(cod_cliente));


CREATE TABLE Detalle_pedidos 
(cod_pedido    INT NOT NULL,
numero_linea  INT NOT NULL,
cod_producto  INT NOT NULL,
cantidad      INT NOT NULL,
PRIMARY KEY (cod_pedido, numero_linea),
    
CONSTRAINT fk_detalle_pedido   
FOREIGN KEY (cod_pedido)   
REFERENCES Pedidos(cod_pedido),

CONSTRAINT fk_detalle_producto 
FOREIGN KEY (cod_producto) 
REFERENCES Productos(cod_producto));


ALTER TABLE oficinas 
ADD CONSTRAINT fk_oficina_director 
FOREIGN KEY (cod_director) 
REFERENCES Empleados(cod_empleado)

/* consultas simples */
/*ejercio 1*/
SELECT 
    descripcion AS "Descripción del Producto",
    precio AS "Precio de Costo",
    ROUND(precio * 1.21, 2) AS "Precio de Costo + IVA (21%)"
FROM Productos
ORDER BY descripcion;

/*ejercio 2*/
SELECT 
    cod_oficina     AS "Código",
    descripcion     AS "Nombre de la Oficina",
    cod_director AS "Código Director"
FROM Oficinas
ORDER BY cod_oficina;

/*ejercio 3*/
SELECT 
    apellido AS "Apellido",
    nombre AS "Nombre",
    fecha_nacimiento AS "Fecha de Cumpleaños",
    TIMESTAMPDIFF(YEAR, fecha_nacimiento, CURDATE()) AS "Edad"
FROM Empleados
ORDER BY apellido, nombre;

/*ejercio 4*/
SELECT 
    apellido AS "Apellido",
    nombre AS "Nombre",
    cod_jefe AS "Código del Jefe"
FROM Empleados
WHERE cod_jefe IS NOT NULL
ORDER BY apellido, nombre;

/*ejercio 5*/
SELECT 
    apellido AS "Apellido",
    nombre AS "Nombre"
FROM Empleados
WHERE nombre = 'María'
ORDER BY apellido;

/*ejercio 6*/
SELECT * 
FROM clientes 
WHERE razon_social LIKE 'L%' 
ORDER BY codigo_cliente;

/*ejercio 7*/
SELECT * 
FROM pedidos
WHERE fecha_pedido >= '2026-03-01'
AND fecha_pedido <= '2026-03-31'  
ORDER BY fecha_pedido;

/*ejercio 8*/
SELECT * 
FROM oficinas
WHERE cod_director IS NULL; 
  
/*ejercio 9*/
SELECT * 
FROM productos 
ORDER BY precio ASC 
LIMIT 4;

/*ejercio 10*/
SELECT 
    e.cod_empleado
FROM empleados e
INNER JOIN datos_contratos dc ON e.cod_empleado = dc.cod_empleado
ORDER BY dc.cuota DESC
LIMIT 3;

/* consultas simples */
/* ejercicio 1*/
SELECT 
    p.descripcion AS "Descripción del Producto",
    f.razon_social AS "Fabricante",
    p.cantidad_stock AS "Stock Actual"
FROM Productos p
INNER JOIN Fabricantes f ON p.cod_fabricante = f.cod_fabricante
ORDER BY f.razon_social ASC, p.descripcion ASC;

/* ejercicio 2*/
SELECT 
    p.cod_pedido AS "Código de Pedido",
    p.fecha_pedido AS "Fecha del Pedido",
    e.apellido AS "Apellido del Empleado",
    c.razón_social AS "Cliente"
FROM Pedidos p
INNER JOIN Empleados e ON p.cod_empleado = e.cod_empleado
INNER JOIN Clientes c ON p.cod_cliente = c.cod_cliente
ORDER BY p.fecha_pedido DESC, p.cod_pedido DESC;

/* ejercicio 3*/
SELECT 
    e.apellido AS "apellido",
    dc.cuota AS "cuota",
    o.descripcion AS "oficina"
FROM empleados e 
INNER JOIN datos_contratos dc ON e.cod_empleado = dc.cod_empleado
INNER JOIN oficinas o ON e.cod_oficina = o.cod_oficina
ORDER BY dc.cuota DESC;

/* ejercicio 4*/
SELECT DISTINCT c.razón_social
FROM clientes c
INNER JOIN pedidos p ON c.cod_cliente = p.cod_cliente
WHERE p.fecha_pedido >= '2026-04-01' 
  AND p.fecha_pedido <= '2026-04-30';

/* ejercicio 5*/
SELECT DISTINCT p.cod_producto, p.descripcion
FROM productos p
INNER JOIN detalle_pedidos dp ON p.cod_producto = dp.cod_producto
INNER JOIN pedidos ped ON dp.cod_pedido = ped.cod_pedido
WHERE ped.fecha_pedido >= '2026-03-01' 
  AND ped.fecha_pedido <= '2026-03-31';

/* ejercicio 6*/
SELECT 
    e.cod_empleado,
    e.apellido AS "Apellido",
    e.nombre AS "Nombre",
    dc.fecha_contrato AS "Fecha de Contrato",
    TIMESTAMPDIFF(YEAR, dc.fecha_contrato, CURDATE()) AS "Años de Antigüedad"
FROM Empleados e
INNER JOIN Datos_contratos dc ON e.cod_empleado = dc.cod_empleado
WHERE TIMESTAMPDIFF(YEAR, dc.fecha_contrato, CURDATE()) > 10
ORDER BY "Años de Antigüedad" DESC, e.apellido ASC;

/* ejercicio 7*/
SELECT 
    c.cod_cliente,
    c.razón_social,
    l.descripcion AS "Tipo de Lista"
FROM Clientes c
INNER JOIN Lista l ON c.cod_lista = l.cod_lista
ORDER BY c.razón_social ASC;

/* ejercicio 8*/
SELECT DISTINCT c.razón_social, p.descripcion
FROM clientes c
INNER JOIN pedidos ped ON c.cod_cliente = ped.cod_cliente
INNER JOIN detalle_pedidos dp ON ped.cod_pedido = dp.cod_pedido
INNER JOIN productos p ON dp.cod_producto = p.cod_producto
ORDER BY c.razón_social ASC, p.descripcion ASC;
 
/* ejercicio 9*/
SELECT 
    f.razon_social AS fabricante,
    p.descripcion AS producto,
    (p.punto_reposición - p.cantidad_stock) AS cantidad_a_comprar
FROM productos p
INNER JOIN fabricantes f ON p.cod_fabricante = f.cod_fabricante
WHERE p.cantidad_stock < p.punto_reposición
ORDER BY f.razon_social ASC, p.descripcion ASC;

/* ejercicio 10*/
SELECT 
    e.cod_empleado,
    e.apellido AS "Apellido",
    e.nombre AS "Nombre",
    dc.cuota AS "Cuota Asignada",
    o.descripcion AS "Oficina"
FROM Empleados e
INNER JOIN Datos_contratos dc ON e.cod_empleado = dc.cod_empleado
INNER JOIN Oficinas o ON e.cod_oficina = o.cod_oficina
WHERE dc.cuota < 50000 OR dc.cuota > 100000
ORDER BY dc.cuota DESC, e.apellido ASC;
`trabajo practico sql``trabajo practico sql`





