CREATE DATABASE EXPLORACOL
GO 

USE EXPLORACOL;

--- TABLA USUARIO ---
CREATE TABLE USUARIO(
id_usuario VARCHAR(36) PRIMARY KEY,
nombre VARCHAR(85) NOT NULL, 
contraseña VARCHAR(100) NOT NULL,
correo VARCHAR(150) NOT NULL UNIQUE,
fecha_registro DATETIME DEFAULT GETDATE()
)

--- TABLA DESTINO ---
CREATE TABLE DESTINO(
ID_destino VARCHAR(36) PRIMARY KEY,
nombre_destino VARCHAR(85) NOT NULL,
ciudad VARCHAR(85) NOT NULL,
informacion VARCHAR(300) NOT NULL,
imagen_destino VARCHAR(260) NOT NULL,
departamento VARCHAR(85) NOT NULL,
ubicacion VARCHAR(300) NOT NULL
)

--- TABLA PROVEEDOR ---
CREATE TABLE PROVEEDOR(
ID_proveedor VARCHAR(36) PRIMARY KEY, 
nombre_proveedor VARCHAR(85) NOT NULL,
correo VARCHAR(150) NOT NULL UNIQUE,
contraseña VARCHAR(100) NOT NULL, 
telefono VARCHAR(20) NOT NULL,
estado_proveedor VARCHAR(20) DEFAULT 'activo' CHECK (LOWER(estado_proveedor) IN ('activo','inactivo', 'pendiente'))
)

--- TABLA SERVICIO ---
CREATE TABLE SERVICIO(
ID_servicio VARCHAR(36) PRIMARY KEY,
descripcion VARCHAR(300) NOT NULL,
precio DECIMAL(10,2) NOT NULL CHECK (precio>=0),
nombre_servicio VARCHAR(100) NOT NULL,
tipo_servicio VARCHAR(50) NOT NULL CHECK (LOWER(tipo_servicio) IN ('alojamiento', 'tours', 'transporte', 'otros servicios turisticos'))
)

--- TABLA INTERMEDIARIA PERTENECE ---
CREATE TABLE PERTENECE(
ID_servicio VARCHAR(36) NOT NULL,
ID_destino VARCHAR(36) NOT NULL,
PRIMARY KEY(ID_servicio, ID_destino),
FOREIGN KEY (ID_servicio) REFERENCES SERVICIO(ID_servicio),
FOREIGN KEY (ID_destino) REFERENCES DESTINO(ID_destino)
)

--- TABLA INTERMEDIARIA PRESTA ---
CREATE TABLE PRESTA(
ID_proveedor VARCHAR(36) NOT NULL,
ID_servicio VARCHAR(36)NOT NULL,
PRIMARY KEY(ID_proveedor, ID_servicio),
FOREIGN KEY (ID_proveedor) REFERENCES PROVEEDOR(ID_proveedor),
FOREIGN KEY (ID_servicio) REFERENCES SERVICIO(ID_servicio)
)

--- TABLA RESERVA ---
CREATE TABLE RESERVA(
id_reserva VARCHAR(36) PRIMARY KEY,	
fecha_reserva DATETIME DEFAULT GETDATE(),
cantidad_personas INT NOT NULL CHECK (cantidad_personas > 0),
fecha_inicio DATE NOT NULL,
fecha_fin DATE NOT NULL,
CHECK(fecha_fin >= fecha_inicio ),
valor_total DECIMAL(10,2) NOT NULL CHECK (valor_total >= 0),
ID_servicio VARCHAR(36) NOT NULL,
id_usuario VARCHAR(36) NOT NULL,
FOREIGN KEY (ID_servicio) REFERENCES SERVICIO(ID_servicio),
FOREIGN KEY (id_usuario) REFERENCES USUARIO(id_usuario)
)

--- TABLA PAGO ---
CREATE TABLE PAGO(
ID_pago VARCHAR(36) PRIMARY KEY,
fecha_pago DATETIME DEFAULT GETDATE(), 
metodo_pago VARCHAR(30) NOT NULL CHECK (LOWER(metodo_pago) IN ('tarjeta de credito', 'tarjeta de debito', 'pse','efectivo' )),
valor_pagado DECIMAL (10,2) NOT NULL CHECK (valor_pagado >= 0),
referencia_pago VARCHAR(36),
comprobante_pago VARCHAR(260),
fecha_confirmacion DATETIME NULL,
id_reserva VARCHAR(36) NOT NULL UNIQUE,
FOREIGN KEY (id_reserva) REFERENCES RESERVA(id_reserva)
)



--- PROCEDIMIENTO ALMANCENADO(USUARIO): RESGISTRAR ---

GO
CREATE PROCEDURE usp_registrarUsuario(
@id_usuario VARCHAR(36),
@nombre VARCHAR(85), 
@contraseña VARCHAR(100),
@correo VARCHAR(150)
)
AS 
BEGIN
INSERT INTO USUARIO(id_usuario,nombre, contraseña, correo)
VALUES
(
@id_usuario,
@nombre, 
@contraseña,
@correo
)
END

--- PRUEBA ALMANCENADO(USUARIO): RESGISTRAR ---
EXECUTE usp_registrarUsuario
'111', 
'Victor Daniel', 
'victordaniel123', 
'victordaniel111@gmail.com'

EXECUTE usp_registrarUsuario 
'222', 
'Andres', 
'andres1243', 
'andres45@gmail.com'

EXECUTE usp_registrarUsuario 
'333',  
'Andrea', 
'andrea1243', 
'andrea4455@gmail.com'

EXECUTE usp_registrarUsuario 
'444',  
'Mariana', 
'mariana451', 
'mariana@gmail.com'

SELECT * FROM USUARIO


 --------------------------------------------------------------------------------------------------------------------------


 --- PROCEDIMIENTO ALMANCENADO(DESTINO): RESGISTRAR ---
 GO
CREATE PROCEDURE usp_registrarDestino(
@ID_destino VARCHAR(36),
@nombre_destino VARCHAR(85),
@ciudad VARCHAR(85),
@informacion VARCHAR(300),
@imagen_destino VARCHAR(260),
@departamento VARCHAR(85),
@ubicacion VARCHAR(300)
)
AS 
BEGIN
INSERT INTO DESTINO(ID_destino,nombre_destino, ciudad, informacion, imagen_destino,departamento,ubicacion)
VALUES
(
@ID_destino,
@nombre_destino,
@ciudad,
@informacion,
@imagen_destino,
@departamento,
@ubicacion
)
END

--- PRUEBA ALMANCENADO(DESTINO): RESGISTRAR ---
EXECUTE usp_registrarDestino 
'DES-001',
'Cartagena de Indias',
'Cartagena',
'Ciudad histórica con murallas y playas del Caribe',
'https://ejemplo.com/imagenes/cartagena.jpg',
'Bolívar', 
'Caribe Colombiano'

EXECUTE usp_registrarDestino 
'DES-002',
'Ronda del Sinú',
'Montería','Parque lineal a orillas del río Sinú, ideal para caminar, ver iguanas y disfrutar de la naturaleza.',
'https://ejemplo.com/imagenes/ronda_sinu.jpg',
'Córdoba', 
'Centro, Avenida Primera, Montería'

EXECUTE usp_registrarDestino 
'DES-003',
'Playas de Tolú',
'Santiago de Tolú',
'Destino playero sobre el Golfo de Morrosquillo, ideal para paseos en bicitaxi, gastronomía marina y viajes a las islas del Tintipán y San Bernardo.',
'https://ejemplo.com/imagenes/tolu_playa.jpg',
'Sucre', 
'Golfo de Morrosquillo, Tolú'

SELECT * FROM DESTINO

--------------------------------------------------------------------------------------------------------------------------


--- PROCEDIMIENTO ALMANCENADO(PROVEEDOR): RESGISTRAR ---
 GO
CREATE PROCEDURE usp_registrarProveedor(
@ID_proveedor VARCHAR(36), 
@nombre_proveedor VARCHAR(85),
@correo VARCHAR(150),
@contraseña VARCHAR(100), 
@telefono VARCHAR(20),
@estado_proveedor VARCHAR(20) = 'activo'
)
AS 
BEGIN
INSERT INTO PROVEEDOR(ID_proveedor,nombre_proveedor, correo, contraseña, telefono, estado_proveedor)
VALUES
(
@ID_proveedor,
@nombre_proveedor,
@correo,
@contraseña,
@telefono,
@estado_proveedor
)
END


--- PRUEBA ALMANCENADO(PROVEEDOR): RESGISTRAR ---
EXECUTE usp_registrarProveedor
'PROV-001',
'Transportes del Sinú',
'transinu@gmail.com',
'pass123',
'3001234567'

EXECUTE usp_registrarProveedor
'PROV-002',
'Caribe Tours & Viajes',
'contacto@caribetours.com',
'caribe2026*',
'3157890123'

EXECUTE usp_registrarProveedor
'PROV-003',
'Paisa Excursiones & City Tours',
'info@paisaexcursiones.com',
'medellin2026*',
'3104561234'

SELECT * FROM PROVEEDOR

--------------------------------------------------------------------------------------------------------------------------

--- PROCEDIMIENTO ALMANCENADO(SERVICIO): RESGISTRAR ---
 GO
CREATE PROCEDURE usp_registrarSERVICIO(
@ID_servicio VARCHAR(36),
@descripcion VARCHAR(300),
@precio DECIMAL(10,2),
@nombre_servicio VARCHAR(100),
@tipo_servicio VARCHAR(50)
)
AS 
BEGIN
INSERT INTO SERVICIO(ID_servicio,descripcion, precio, nombre_servicio, tipo_servicio)
VALUES
(
@ID_servicio,
@descripcion,
@precio,
@nombre_servicio,
@tipo_servicio
)
END


--- PRUEBA ALMANCENADO(SERVICIO): RESGISTRAR ---
EXECUTE usp_registrarSERVICIO
'SER-001',
'Recorrido guiado en lancha por las islas y manglares con equipo de seguridad incluido',
120000.00,
'Tour en Lancha por el Golfo', 
'transporte'

EXECUTE usp_registrarSERVICIO
'SER-002', 
'Caminata ecológica por la Ronda del Sinú con avistamiento de fauna local y guía bilingüe', 
45000.00, 
'Caminata Ecológica Guiada', 
'tours'

EXECUTE usp_registrarSERVICIO 
'SER-003', 
'Alquiler de cuatrimotos para recorrido por la playa durante 1 hora', 
90000.00, 
'Alquiler de Cuatrimoto', 
'otros servicios turisticos'

SELECT * FROM SERVICIO 

--------------------------------------------------------------------------------------------------------------------------

--- PROCEDIMIENTO ALMANCENADO(RESERVA): RESGISTRAR ---

 GO
CREATE PROCEDURE usp_registrarReserva(
@id_reserva VARCHAR(36),
@cantidad_personas INT,
@fecha_inicio DATE,
@fecha_fin DATE,
@valor_total DECIMAL(10,2),
@ID_servicio VARCHAR(36),
@id_usuario VARCHAR(36)
)
AS 
BEGIN
INSERT INTO RESERVA(id_reserva, cantidad_personas, fecha_inicio, fecha_fin,valor_total,ID_servicio, id_usuario)
VALUES
(
@id_reserva,
@cantidad_personas,
@fecha_inicio,
@fecha_fin,
@valor_total,
@ID_servicio,
@id_usuario
)
END


--- PRUEBA ALMANCENADO(RESERVA): RESGISTRAR ---
EXECUTE usp_registrarReserva
'RES-001',
2,                     
'2026-10-01',           
'2026-10-05',          
240000.00,         
'SER-001',              
'111'

EXECUTE usp_registrarReserva
'RES-002',
4,                     
'2026-09-10',           
'2026-10-12',          
840000.00,         
'SER-002',              
'222'

EXECUTE usp_registrarReserva
'RES-003',
3,                     
'2026-06-10',           
'2026-06-15',          
250000.00,         
'SER-003',              
'333'


SELECT * FROM RESERVA


--------------------------------------------------------------------------------------------------------------------------

--- PROCEDIMIENTO ALMANCENADO(PAGO): RESGISTRAR ---

 GO
CREATE PROCEDURE usp_registrarPago(
@ID_pago VARCHAR(36), 
@metodo_pago VARCHAR(30),
@valor_pagado DECIMAL (10,2),
@id_reserva VARCHAR(36),
@referencia_pago VARCHAR(36) = NULL,
@comprobante_pago VARCHAR(260) = NULL,
@fecha_confirmacion DATETIME = NULL
)
AS 
BEGIN
INSERT INTO PAGO(ID_pago,metodo_pago, valor_pagado, id_reserva,referencia_pago,comprobante_pago, fecha_confirmacion )
VALUES
(
@ID_pago, 
@metodo_pago,
@valor_pagado,
@id_reserva,
@referencia_pago,
@comprobante_pago,
ISNULL(@fecha_confirmacion, GETDATE())
)
END


--- PRUEBA ALMANCENADO(PAGO): RESGISTRAR ---
EXECUTE usp_registrarPago
'PAG-001', 
'pse', 
240000.00, 
'RES-001'

EXECUTE usp_registrarPago
'PAG-002', 
'tarjeta de credito', 
1000000.00, 
'RES-002',
'REF-987654321',                                   
'https://exploracol.com/comprobantes/pag-002.pdf'

EXECUTE usp_registrarPago
'PAG-003', 
'tarjeta de debito', 
800000.00, 
'RES-003'

SELECT * FROM PAGO


--------------------------------------------------------------------------------------------------------------------------
--------------------------------------------------------------------------------------------------------------------------


--- PROCEDIMIENTO ALMANCENADO(USUARIO): ACTUALIZAR ---
GO
CREATE PROCEDURE usp_actualizarUsuario (
@id_usuario VARCHAR(36),
@nombre VARCHAR(85)= NULL, 
@contraseña VARCHAR(100) = NULL,
@correo VARCHAR(150) = NULL
)
AS
BEGIN
update USUARIO SET
nombre = ISNULL (@nombre,nombre ),
contraseña = ISNULL (@contraseña,contraseña ),
correo = ISNULL (@correo, correo)
WHERE id_usuario = @id_usuario
END


--- PRUEBA ALMANCENADO(USUARIO): ACTUALIZAR ---
EXECUTE usp_actualizarUsuario
@id_usuario = '111',
@nombre = 'Victor Daniel Cano'

EXECUTE usp_actualizarUsuario
@id_usuario = '222',
@nombre = 'Andres Escobar',
@correo ='andresescobar@gmail.co,'

EXECUTE usp_actualizarUsuario
@id_usuario = '333',
@contraseña = 'andrea123456'

SELECT * FROM USUARIO



--------------------------------------------------------------------------------------------------------------------------
--- PROCEDIMIENTO ALMANCENADO(DESTINO): ACTUALIZAR ---
GO
CREATE PROCEDURE usp_actualizarDestino (
@ID_destino VARCHAR(36),
@nombre_destino VARCHAR(85) = NULL,
@ciudad VARCHAR(85) = NULL,
@informacion VARCHAR(300) = NULL,
@imagen_destino VARCHAR(260)= NULL,
@departamento VARCHAR(85)= NULL,
@ubicacion VARCHAR(300) = NULL
)
AS
BEGIN
update DESTINO SET
nombre_destino = ISNULL (@nombre_destino, nombre_destino),
ciudad = ISNULL (@ciudad,ciudad ),
informacion = ISNULL (@informacion, informacion ),
imagen_destino = ISNULL (@imagen_destino, imagen_destino),
departamento = ISNULL (@departamento, departamento),
ubicacion = ISNULL (@ubicacion, ubicacion)
WHERE ID_destino  = @ID_destino 
END


--- PRUEBA ALMANCENADO(DESTINO): ACTUALIZAR ---

EXECUTE usp_actualizarDestino
@ID_destino = 'DES-001',
@nombre_destino = 'Murallas de Cartagena',
@informacion = 'La ciudad amurallada de Cartagena es el casco histórico de Cartagena de Indias, rodeado por más de 11 kilómetros de murallas construidas a partir de 1586 para protegerla de piratas e invasiones.'

EXECUTE usp_actualizarDestino
@ID_destino = 'DES-002',
@informacion = 'Destino playero a la isla del Tintipán.',
@ubicacion = 'Isla del Tintipán '


SELECT * FROM DESTINO

--------------------------------------------------------------------------------------------------------------------------
--- PROCEDIMIENTO ALMANCENADO(PROVEEDOR): ACTUALIZAR ---
GO
CREATE PROCEDURE usp_actualizarProveedor (
@ID_proveedor VARCHAR(36), 
@nombre_proveedor VARCHAR(85) = NULL,
@correo VARCHAR(150) = NULL,
@contraseña VARCHAR(100) = NULL, 
@telefono VARCHAR(20) = NULL,
@estado_proveedor VARCHAR(20) = NULL
)
AS
BEGIN
update PROVEEDOR SET
nombre_proveedor = ISNULL (@nombre_proveedor, nombre_proveedor),
correo = ISNULL (@correo,correo),
contraseña = ISNULL (@contraseña, contraseña ),
telefono = ISNULL (@telefono, telefono),
estado_proveedor = ISNULL (@estado_proveedor, estado_proveedor)
WHERE ID_proveedor  = @ID_proveedor 
END


--- PRUEBA ALMANCENADO(PROVEEDOR): ACTUALIZAR ---

EXECUTE usp_actualizarProveedor
@ID_proveedor = 'PROV-001',
@estado_proveedor = 'inactivo',
@telefono = '3104548924'


EXECUTE usp_actualizarProveedor
@ID_proveedor = 'PROV-002',
@nombre_proveedor = 'Tours del caribe',
@contraseña = 'caribe1224*'


SELECT * FROM PROVEEDOR


--------------------------------------------------------------------------------------------------------------------------
--- PROCEDIMIENTO ALMANCENADO(SERVICIO): ACTUALIZAR ---
GO
CREATE PROCEDURE usp_actualizarServicio (
@ID_servicio VARCHAR(36),
@descripcion VARCHAR(300) = NULL,
@precio DECIMAL(10,2) = NULL,
@nombre_servicio VARCHAR(100)= NULL,
@tipo_servicio VARCHAR(50)= NULL
)
AS
BEGIN
update SERVICIO SET
descripcion = ISNULL (@descripcion, descripcion),
precio = ISNULL (@precio,precio),
nombre_servicio = ISNULL (@nombre_servicio, nombre_servicio ),
tipo_servicio = ISNULL (@tipo_servicio, tipo_servicio)
WHERE ID_servicio  = @ID_servicio 
END


--- PRUEBA ALMANCENADO(SERVICIO): ACTUALIZAR ---

EXECUTE usp_actualizarServicio
@ID_servicio = 'SER-001',
@nombre_servicio = 'Recorrido en lancha'


EXECUTE usp_actualizarServicio
@ID_servicio = 'SER-002',
@nombre_servicio = 'Caminata',
@precio = 120000.00

SELECT * FROM SERVICIO



--------------------------------------------------------------------------------------------------------------------------
--- PROCEDIMIENTO ALMANCENADO(RESERVA): ACTUALIZAR ---
GO
CREATE PROCEDURE usp_actualizarReserva(
@id_reserva VARCHAR(36),
@cantidad_personas INT = NULL,
@fecha_inicio DATE = NULL,
@fecha_fin DATE = NULL,
@valor_total DECIMAL(10,2) = NULL,
@ID_servicio VARCHAR(36) = NULL,
@id_usuario VARCHAR(36) = NULL
)
AS
BEGIN
update RESERVA SET
cantidad_personas = ISNULL (@cantidad_personas, cantidad_personas),
fecha_inicio = ISNULL (@fecha_inicio,fecha_inicio),
fecha_fin = ISNULL (@fecha_fin, fecha_fin ),
valor_total = ISNULL (@valor_total, valor_total),
ID_servicio = ISNULL (@ID_servicio, ID_servicio),
id_usuario = ISNULL (@id_usuario, id_usuario)
WHERE id_reserva  = @id_reserva
END


--- PRUEBA ALMANCENADO(RESERVA): ACTUALIZAR ---

EXECUTE usp_actualizarReserva
@id_reserva = 'RES-001',
@cantidad_personas = 6,
@valor_total = 1400000


EXECUTE usp_actualizarReserva 
@id_reserva = 'RES-002',
@fecha_inicio = '2026-11-01',
@fecha_fin = '2026-11-05';

SELECT * FROM RESERVA


--------------------------------------------------------------------------------------------------------------------------
--- PROCEDIMIENTO ALMANCENADO(PAGO): ACTUALIZAR ---
GO
CREATE PROCEDURE usp_actualizarPago(
@ID_pago VARCHAR(36), 
@metodo_pago VARCHAR(30) = NULL,
@valor_pagado DECIMAL (10,2) = NULL,
@id_reserva VARCHAR(36) = NULL, 
@referencia_pago VARCHAR(36) = NULL,
@comprobante_pago VARCHAR(260) = NULL,
@fecha_confirmacion DATETIME = NULL
)
AS
BEGIN
update PAGO SET
metodo_pago = ISNULL (@metodo_pago, metodo_pago),
valor_pagado = ISNULL (@valor_pagado,valor_pagado),
id_reserva = ISNULL (@id_reserva, id_reserva ),
referencia_pago = ISNULL (@referencia_pago, referencia_pago),
comprobante_pago = ISNULL (@comprobante_pago, comprobante_pago),
fecha_confirmacion = ISNULL (@fecha_confirmacion, fecha_confirmacion)
WHERE ID_pago  = @ID_pago
END


--- PRUEBA ALMANCENADO(PAGO): ACTUALIZAR ---

EXECUTE usp_actualizarPago 
@ID_pago = 'PAG-001',
@comprobante_pago = 'https://exploracol.com/comprobantes/recibo_001.pdf',
@fecha_confirmacion = '2026-09-23 15:30:00'


EXECUTE usp_actualizarPago 
@ID_pago = 'PAG-002',
@metodo_pago = 'pse',
@referencia_pago = 'PSE-987654321'

SELECT * FROM PAGO


--------------------------------------------------------------------------------------------------------------------------
--------------------------------------------------------------------------------------------------------------------------


--- PROCEDIMIENTO ALMANCENADO(USUARIO): ELIMINAR ---
GO
CREATE PROCEDURE usp_eliminarUsuario(
@id_usuario VARCHAR(36)
)
as
begin
delete from USUARIO where id_usuario = @id_usuario
end


--- PRUEBA ALMANCENADO(USUARIO): ELIMINAR ---

EXECUTE usp_eliminarUsuario @id_usuario = '111'
EXECUTE usp_eliminarUsuario @id_usuario = '222'
 ---id usuario es fk en reserva, por lo que no se puede eliminar por restricciones de SQL
SELECT * FROM USUARIO


--------------------------------------------------------------------------------------------------------------------------

--- PROCEDIMIENTO ALMANCENADO(DESTINO): ELIMINAR ---
GO
CREATE PROCEDURE usp_eliminaDestino(
@ID_destino VARCHAR(36)
)
as
begin
delete from DESTINO where ID_destino = @ID_destino
end


--- PRUEBA ALMANCENADO(DESTINO): ELIMINAR ---

EXECUTE usp_eliminaDestino @ID_destino = 'DES-001'

SELECT * FROM DESTINO


--------------------------------------------------------------------------------------------------------------------------

--- PROCEDIMIENTO ALMANCENADO(PROVEEDOR): ELIMINAR ---
GO
CREATE PROCEDURE usp_eliminaProveedor(
@ID_proveedor VARCHAR(36)
)
as
begin
delete from PROVEEDOR where ID_proveedor  = @ID_proveedor 
end


--- PRUEBA ALMANCENADO(PROVEEDOR): ELIMINAR ---

EXECUTE usp_eliminaProveedor @ID_proveedor  = 'PROV-001'

SELECT * FROM PROVEEDOR

--------------------------------------------------------------------------------------------------------------------------

--- PROCEDIMIENTO ALMANCENADO(SERVICIO): ELIMINAR ---
GO
CREATE PROCEDURE usp_eliminaServicio(
@ID_servicio VARCHAR(36)
)
as
begin
delete from SERVICIO where ID_servicio  = @ID_servicio
end


--- PRUEBA ALMANCENADO(SERVICIO): ELIMINAR ---

EXECUTE usp_eliminaServicio @ID_servicio = 'SER-001'

---ID_servicio es FK en RESERVA, por lo que no se puede eliminar por restricciones de SQL.

SELECT * FROM SERVICIO


--------------------------------------------------------------------------------------------------------------------------

--- PROCEDIMIENTO ALMANCENADO(RESERVA): ELIMINAR ---
GO
CREATE PROCEDURE usp_eliminaReserva(
@id_reserva VARCHAR(36)
)
as
begin
delete from RESERVA where id_reserva  = @id_reserva
end


--- PRUEBA ALMANCENADO(RESERVA): ELIMINAR ---

EXECUTE usp_eliminaReserva @id_reserva  = 'RES-001'
--- id_reserva es FK en PAGO, por lo que no se puede eliminar por restricciones de SQL.
SELECT * FROM RESERVA


--------------------------------------------------------------------------------------------------------------------------

--- PROCEDIMIENTO ALMANCENADO(PAGO): ELIMINAR ---
GO
CREATE PROCEDURE usp_eliminaPago(
@ID_pago VARCHAR(36)
)
as
begin
delete from PAGO where ID_pago = @ID_pago
end


--- PRUEBA ALMANCENADO(PAGO): ELIMINAR ---

EXECUTE usp_eliminaPago @ID_pago  = 'PAG-001'

SELECT * FROM PAGO



--------------------------------------------------------------------------------------------------------------------------
--------------------------------------------------------------------------------------------------------------------------

--- PROCEDIMIENTO ALMANCENADO(USUARIO): CONSULTAR ---
GO
CREATE PROCEDURE usp_obtenerUsuario
@id_usuario VARCHAR(36)
 
as
begin
select * from USUARIO where id_usuario = @id_usuario
end

--- PRUEBA ALMANCENADO(USUARIO): CONSULTAR ---

EXECUTE usp_obtenerUsuario @id_usuario = '111'



--------------------------------------------------------------------------------------------------------------------------

--- PROCEDIMIENTO ALMANCENADO(DESTINO): CONSULTAR ---
GO
CREATE PROCEDURE usp_obtenerDestino
@ID_destino VARCHAR(36)
 
as
begin
select * from DESTINO where ID_destino = @ID_destino
end

--- PRUEBA ALMANCENADO(DESTINO): CONSULTAR ---

EXECUTE usp_obtenerDestino @ID_destino = 'DES-003'


--------------------------------------------------------------------------------------------------------------------------

--- PROCEDIMIENTO ALMANCENADO(PROVEEDOR): CONSULTAR ---
GO
CREATE PROCEDURE usp_obtenerProveedor
@ID_proveedor VARCHAR(36)
 
as
begin
select * from PROVEEDOR where ID_proveedor = @ID_proveedor
end

--- PRUEBA ALMANCENADO(PROVEEDOR): CONSULTAR ---

EXECUTE usp_obtenerProveedor @ID_proveedor = 'PROV-003'


--------------------------------------------------------------------------------------------------------------------------

--- PROCEDIMIENTO ALMANCENADO(SERVICIO): CONSULTAR ---
GO
CREATE PROCEDURE usp_obtenerServicio
@ID_servicio VARCHAR(36)
 
as
begin
select * from SERVICIO where ID_servicio = @ID_servicio
end

--- PRUEBA ALMANCENADO(SERVICIO): CONSULTAR ---

EXECUTE usp_obtenerServicio @ID_servicio = 'SER-001'


--------------------------------------------------------------------------------------------------------------------------

--- PROCEDIMIENTO ALMANCENADO(RESERVA): CONSULTAR ---
GO
CREATE PROCEDURE usp_obtenerReserva
@id_reserva VARCHAR(36)
 
as
begin
select * from RESERVA where id_reserva = @id_reserva
end

--- PRUEBA ALMANCENADO(RESERVA): CONSULTAR ---

EXECUTE usp_obtenerReserva @id_reserva = 'RES-001'


--------------------------------------------------------------------------------------------------------------------------

--- PROCEDIMIENTO ALMANCENADO(PAGO): CONSULTAR ---
GO
CREATE PROCEDURE usp_obtenerPago
@ID_pago VARCHAR(36)
 
as
begin
select * from PAGO where ID_pago = @ID_pago
end

--- PRUEBA ALMANCENADO(PAGO): CONSULTAR ---

EXECUTE usp_obtenerPago @ID_pago = 'PAG-002'



--------------------------------------------------------------------------------------------------------------------------
--------------------------------------------------------------------------------------------------------------------------

--- PROCEDIMIENTO ALMANCENADO(USUARIO): LISTAR ---
GO
CREATE PROCEDURE usp_listarUsuario
as
begin
SELECT * FROM USUARIO
end

--- PRUEBA ALMANCENADO(USUARIO): LISTAR ---

EXECUTE usp_listarUsuario


--------------------------------------------------------------------------------------------------------------------------

--- PROCEDIMIENTO ALMANCENADO(DESTINO): LISTAR ---
GO
CREATE PROCEDURE usp_listarDestino
as
begin
SELECT * FROM DESTINO
end

--- PRUEBA ALMANCENADO(DESTINO): LISTAR ---

EXECUTE usp_listarDestino



--------------------------------------------------------------------------------------------------------------------------

--- PROCEDIMIENTO ALMANCENADO(PROVEEDOR): LISTAR ---
GO
CREATE PROCEDURE usp_listarProveedor
as
begin
SELECT * FROM PROVEEDOR
end

--- PRUEBA ALMANCENADO(PROVEEDOR): LISTAR ---

EXECUTE usp_listarProveedor


--------------------------------------------------------------------------------------------------------------------------

--- PROCEDIMIENTO ALMANCENADO(SERVICIO): LISTAR ---
GO
CREATE PROCEDURE usp_listarServicio
as
begin
SELECT * FROM SERVICIO
end

--- PRUEBA ALMANCENADO(SERVICIO): LISTAR ---

EXECUTE usp_listarServicio


--------------------------------------------------------------------------------------------------------------------------

--- PROCEDIMIENTO ALMANCENADO(RESERVA): LISTAR ---
GO
CREATE PROCEDURE usp_listarReserva
as
begin
SELECT * FROM RESERVA
end

--- PRUEBA ALMANCENADO(RESERVA): LISTAR ---

EXECUTE usp_listarReserva


--------------------------------------------------------------------------------------------------------------------------

--- PROCEDIMIENTO ALMANCENADO(PAGO): LISTAR ---
GO
CREATE PROCEDURE usp_listarPago
as
begin
SELECT * FROM PAGO
end

--- PRUEBA ALMANCENADO(PAGO): LISTAR ---

EXECUTE usp_listarPago