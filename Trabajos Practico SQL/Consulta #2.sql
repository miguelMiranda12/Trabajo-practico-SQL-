CREATE TABLE clientes
(cod_cliente INT PRIMARY KEY,
nombre VARCHAR(20) NOT NULL,
domicilio VARCHAR(20) NOT NULL,
provincia VARCHAR (20) NOT NULL); 

CREATE TABLE productos
(cod_producto INT PRIMARY KEY,
nombre_producto VARCHAR(120) NOT NULL);


CREATE TABLE ITEM_VENTAS 
(numero_factura INT NOT NULL,
codigo_producto INT NOT NULL,
cantidad INT NOT NULL,
precio DECIMAL(10, 2) NOT NULL,
PRIMARY KEY (numero_factura),
FOREIGN KEY (codigo_producto) 
REFERENCES productos(cod_producto));


CREATE TABLE ventas 
(numero_factura INT NOT NULL,
cod_cliente INT NOT NULL,
fecha DATE NOT NULL,
PRIMARY KEY (numero_factura),
FOREIGN KEY (cod_cliente) 
REFERENCES CLIENTES(cod_cliente));

/* ejercicio 1*/
SELECT MAX(cantidad) AS cantidad_maxima 
FROM item_ventas;

/* ejercicio 2*/
SELECT SUM(cantidad) AS total_vendido
FROM ITEM_VENTAS
WHERE codigo_producto = 'c';

/* ejercicio 3*/
SELECT 
    p.nombre_producto, 
    SUM(iv.cantidad) AS total_unidades_vendidas
FROM ITEM_VENTAS iv
INNER JOIN PRODUCTOS p ON iv.codigo_producto = p.cod_producto
GROUP BY p.cod_producto, p.nombre_producto
ORDER BY total_unidades_vendidas DESC;

/* ejercicio 4*/
SELECT 
    p.nombre_producto, 
    SUM(iv.cantidad) AS total_unidades_vendidas
FROM ITEM_VENTAS iv
INNER JOIN PRODUCTOS p ON iv.codigo_producto = p.cod_producto
GROUP BY p.cod_producto, p.nombre_producto
HAVING SUM(iv.cantidad) > 30
ORDER BY p.nombre_producto ASC;

/* ejercicio 5*/
SELECT 
    c.cod_cliente, 
    c.nombre, 
    COUNT(v.numero_factura) AS total_compras
FROM CLIENTES c
INNER JOIN VENTAS v ON c.cod_cliente = v.cod_cliente
GROUP BY c.cod_cliente, c.nombre
ORDER BY total_compras DESC;

/* ejercicio 6*/
SELECT 
    iv.codigo_producto, 
    AVG(iv.cantidad) AS promedio_unidades_vendidas
FROM ITEM_VENTAS iv
INNER JOIN VENTAS v ON iv.numero_factura = v.numero_factura
WHERE v.cod_cliente = 1
GROUP BY iv.codigo_producto;

