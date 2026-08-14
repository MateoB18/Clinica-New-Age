use CLINICA_NEWAGE;
set dateformat dmy;
go


-- ==========================================
-- SECCIÓN 1: CONSULTAS SQL
-- ==========================================

--1. Mostrar los datos de los Pacientes que realizaron consultas y luego compraron productos naturales. 
SELECT DISTINCT p.PacienteID, p.Nombre FROM Paciente p, Turno t, Consulta c, Venta v, DetalleVenta dv, Producto prod
WHERE (p.PacienteID = t.PacienteID and t.TurnoID = c.TurnoID) and (p.PacienteID = v.PacienteID and v.VentaID = dv.VentaID and dv.ProductoID = prod.ProductoID and prod.Tipo = 'Natural'); 

/*2.Mostrar para cada tipo de producto, los productos más vendidos (considerar los $) , se
debe mostrar: Tipo de Producto, Nombre del Producto, el MontoTotal Vendido, la cantidad
de unidades vendidas y solo se deben tomar en cuenta productos solo si el “Monto Total
Vendido” supera $5000 , Ordenar por tipo Ascendente y por el “Monto Total Vendido”
descendente.*/

SELECT 
    prod.Tipo,
    prod.Nombre,
    SUM(dv.Cantidad * dv.PrecioUnitario) AS MontoTotalVendido,
    SUM(dv.Cantidad) AS CantidadVendida
FROM DetalleVenta dv, Producto prod
WHERE dv.ProductoID = prod.ProductoID
GROUP BY prod.Tipo, prod.Nombre
HAVING SUM(dv.Cantidad * dv.PrecioUnitario) = ( --esto me da el mayor monto
    SELECT MAX(VentaTotal) --hago asi sino me lanza un error al poner el max por dentro
    FROM (
        SELECT 
            p2.Tipo,
            SUM(dv2.Cantidad * dv2.PrecioUnitario) AS VentaTotal --esto me da dentro de cada tipo el mayor monto
        FROM DetalleVenta dv2, Producto p2
        WHERE dv2.ProductoID = p2.ProductoID
        AND p2.Tipo = prod.Tipo
        GROUP BY p2.Tipo, p2.Nombre
    ) AS SubTotales
)
AND SUM(dv.Cantidad * dv.PrecioUnitario) > 5000 --solo los que sueperan los 5000
ORDER BY prod.Tipo ASC, MontoTotalVendido DESC;

--3. Mostrar los datos de los Pacientes y de las Especialidades con mayor número de pacientes únicos. 
SELECT DISTINCT p.PacienteID, p.Nombre, pr.Especialidad
FROM Paciente p, Turno t, Profesional pr
WHERE p.PacienteID = t.PacienteID
  AND t.ProfesionalID = pr.ProfesionalID
  AND pr.Especialidad IN (
      SELECT TOP 1 WITH TIES pr2.Especialidad
      FROM Turno t2, Profesional pr2
      WHERE t2.ProfesionalID = pr2.ProfesionalID
      GROUP BY pr2.Especialidad
      ORDER BY COUNT(DISTINCT t2.PacienteID) DESC
  )
ORDER BY pr.Especialidad, p.Nombre;

--4. Mostrar los datos de los Pacientes que han comprado más productos que el promedio general de productos vendidos del año anterior. 
SELECT 
    p.PacienteID,
    p.Nombre,
    SUM(dv.Cantidad) AS TotalProductosComprados
FROM Paciente p, Venta v, DetalleVenta dv
WHERE p.PacienteID = v.PacienteID
  AND v.VentaID = dv.VentaID
GROUP BY p.PacienteID, p.Nombre
HAVING SUM(dv.Cantidad) > (
    SELECT AVG(Sub.TotalProductos)
    FROM (
        SELECT SUM(dv2.Cantidad) AS TotalProductos
        FROM DetalleVenta dv2, Venta v2
        WHERE dv2.VentaID = v2.VentaID
          AND YEAR(v2.FechaVenta) = 2024
        GROUP BY v2.PacienteID
    ) AS Sub
)
ORDER BY TotalProductosComprados DESC;

--5. Mostrar los datos de los Profesionales con honorarios mayores al promedio de su especialidad en el año anterior.
--Consultar como resolverla ya que no tengo anio en tabla profesional

--No entendi muy bien como resolverla asi que hice los porfesionales que superan el promedio de su misma especialidad
SELECT pr.*
FROM Profesional pr
WHERE pr.Honorarios >
(
    SELECT AVG(pr2.Honorarios)
    FROM Profesional pr2
    WHERE pr2.Especialidad = pr.Especialidad
);




--6. Mostrar los datos de los Turnos de pacientes cuya última consulta contiene las palabra "estrés" o “stress”, “ansiedad” , o “angustia”. 
SELECT t.*
FROM Turno t, Paciente p, Consulta c
WHERE p.PacienteID = t.PacienteID
  AND t.TurnoID = c.TurnoID
  AND c.Fecha = (
      SELECT MAX(c2.Fecha)
      FROM Consulta c2, Turno t2
      WHERE c2.TurnoID = t2.TurnoID
        AND t2.PacienteID = p.PacienteID
  )
  AND (
      c.Diagnostico like '%estrés%' or
      c.Diagnostico like '%stress%' or
      c.Diagnostico like '%ansiedad%' or
      c.Diagnostico like '%angustia%'
  );


-- ==========================================
-- SECCIÓN 2: PROCEDIMIENTOS ALMACENADOS
-- ==========================================

/*1. Construir un Procedimiento almacenado “SP_Registro _Ventas_Devoluciones” que reciba como
parámetro ID_producto, Cantidad de Unidades, el tipo de operación (Venta o Devolución) y
realice la actualización del Stock y devuelva como parámetro el Stock final resultante y también
devuelva un mensaje indicando si la operación se realizó correctamente o hubo algún
inconveniente. Considere las restricciones de No poder dejar Stock en Negativo y si el Stock
quedase en CERO, notificarlo en el mensaje.*/
CREATE PROCEDURE SP_Registro_Ventas_Devoluciones
@ID_producto INT,
@CantUnidades INT,
@TipoOperacion VARCHAR(15),
@StockFinal INT OUTPUT,
@Mensaje VARCHAR(50) OUTPUT
AS
BEGIN
    DECLARE @StockActual INT;

    SELECT 
        @StockActual = Stock 
    FROM Producto 
    WHERE @ID_producto = Producto.ProductoID;

    IF NOT EXISTS (SELECT 1 FROM Producto WHERE ProductoID = @ID_Producto) --valido que exista el producto anted de hacer venta o devolucion
BEGIN
    SET @Mensaje = 'El producto indicado no existe.';
    RETURN;
END;

    IF @TipoOperacion = 'Venta'
    BEGIN
        IF @StockActual < @CantUnidades
        BEGIN 
            SET @Mensaje = 'No hay stock suficiente para la venta';
            RETURN;
        END;
        SET @StockFinal = @StockActual - @CantUnidades; -- si hay stock suficiente resto las unidades que venda
    END
    ELSE IF @TipoOperacion = 'Devolucion'
    BEGIN
        SET @StockFinal = @StockActual + @CantUnidades;
    END
    ELSE
    BEGIN
        SET @Mensaje = 'Tipo de operacion invalida';
        RETURN;
    END;

    UPDATE Producto
    SET Stock = @StockFinal
    WHERE ProductoID = @ID_Producto;

    IF @StockFinal = 0
        SET @Mensaje = 'Operacion completada. El stock actual es 0';
    ELSE
        SET @Mensaje = 'Operacion completada correctamente';
END;
GO

/*prueba de funcionamiento

DECLARE @StockFinal INT,
@Mensaje VARCHAR(50);

EXEC SP_Registro_Ventas_Devoluciones 20, 278, 'Devolucion', @Stockfinal output, @Mensaje output;

SELECT @StockFinal AS StockFinal, 
       @Mensaje AS Mensaje;*/


-- ==========================================
-- SECCIÓN 3: FUNCIONES
-- ==========================================

/*1.Crear una función Tabular, que permita devolver para un paciente dado, los Próximos turnos
que tiene agendados dicho paciente. */

CREATE FUNCTION TurnosPaciente(@PacienteID int)
RETURNS TABLE
AS
RETURN
(
    SELECT 
        t.TurnoID,
        t.FechaHora,
        t.Estado,
        pr.Nombre AS Profesional,
        pr.Especialidad
    FROM Turno t, Profesional pr
    WHERE 
        t.ProfesionalID = pr.ProfesionalID
        AND t.PacienteID = @PacienteID
        AND t.Estado = 'Agendado'
        AND t.FechaHora > GETDATE()
);
GO

--SELECT * FROM TurnosPaciente(2); prueba de funcion


-- ==========================================
-- SECCIÓN 4: VISTAS
-- ==========================================

/*1. Crear una vista “vw_DisponibilidadProfesionales” que muestre la Disponibilidad de
profesionales, con los siguientes datos: ID del Profesional, Nombre del Profesional,
Especialidad, cantidad de Turnos Activos, Cantidad de Turnos Disponibles, en el año en curso
y cuantos turnos ocupó en año anterior. */

CREATE VIEW vw_DisponibilidadProfesionales
AS
SELECT 
    pr.ProfesionalID,
    pr.Nombre,
    pr.Especialidad,

    -- Turnos activos del año actual (Agendado o Realizado)
    (SELECT COUNT(*)
     FROM Turno t
     WHERE t.ProfesionalID = pr.ProfesionalID
       AND YEAR(t.FechaHora) = YEAR(GETDATE())
       AND t.Estado IN ('Agendado','Realizado')
    ) AS TurnosActivos,

    -- Turnos disponibles del año actual (Cancelado)
    (SELECT COUNT(*)
     FROM Turno t
     WHERE t.ProfesionalID = pr.ProfesionalID
       AND YEAR(t.FechaHora) = YEAR(GETDATE())
       AND t.Estado = 'Cancelado'
    ) AS TurnosDisponibles,

    -- Turnos ocupados en el año anterior (solo Realizados)
    (SELECT COUNT(*)
     FROM Turno t
     WHERE t.ProfesionalID = pr.ProfesionalID
       AND YEAR(t.FechaHora) = YEAR(GETDATE()) - 1 
       AND t.Estado = 'Realizado'
    ) AS TurnosAnioAnterior

FROM Profesional pr;
GO

--GETDATE() -1 me da un anio menos
--SELECT * FROM vw_DisponibilidadProfesionales; prueba de funcionamiento


-- ==========================================
-- SECCIÓN 5: DISPARADORES (TRIGGERS)
-- ==========================================

/*1. Crear un Disparador (Trigger): “trg_MantenimientoStock : que permita mantener actualizado
el Stock de los productos vendidos, cada vez que se ingrese una Venta, se elimine una Venta o
se actualicen las Cantidades de una venta existente, se debe actualizar el Stock de los
productos implicados, además se debe controlar y emitir una mensaje de alerta cuando el
Stock resultante en un producto quede por debajo de 5 unidades. 
 */

 CREATE TRIGGER trg_MantenimientoStock
ON DetalleVenta
AFTER INSERT, DELETE, UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (SELECT 1 FROM inserted WHERE DetalleID NOT IN (SELECT DetalleID FROM deleted))
    BEGIN
        UPDATE Producto
        SET Stock = Stock - i.Cantidad
        FROM Producto, inserted i
        WHERE Producto.ProductoID = i.ProductoID;

        SELECT 'ALERTA: STOCK BAJO' AS Mensaje, Producto.*
        FROM Producto, inserted i
        WHERE Producto.ProductoID = i.ProductoID
          AND Producto.Stock < 5;
    END


    IF EXISTS (SELECT 1 FROM deleted WHERE DetalleID NOT IN (SELECT DetalleID FROM inserted))
    BEGIN
        UPDATE Producto
        SET Stock = Stock + d.Cantidad
        FROM Producto, deleted d
        WHERE Producto.ProductoID = d.ProductoID;

        SELECT 'ALERTA: STOCK BAJO' AS Mensaje, Producto.*
        FROM Producto, deleted d
        WHERE Producto.ProductoID = d.ProductoID
          AND Producto.Stock < 5;
    END


    IF EXISTS (SELECT 1 FROM inserted i, deleted d WHERE i.DetalleID = d.DetalleID)
    BEGIN
        UPDATE Producto
        SET Stock = Stock - (i.Cantidad - d.Cantidad)
        FROM Producto, inserted i, deleted d
        WHERE Producto.ProductoID = i.ProductoID
          AND i.DetalleID = d.DetalleID;

        SELECT 'ALERTA: STOCK BAJO' AS Mensaje, Producto.*
        FROM Producto, inserted i
        WHERE Producto.ProductoID = i.ProductoID
          AND Producto.Stock < 5;
    END
END;
GO


/*2. Crear un Disparador (Trigger): “trg_PreventDeleteTurnoAtendido” que impida la eliminación
de turnos con consulta asociada y registre todos los intentos fallidos de eliminación en una
Tabla de Auditoria: “AuditoriaTurnosCancelados” cuya estructura se describe a continuación.
Este trigger refuerza la lógica de negocio sin alterar el modelo. Es ideal cuando:
 No se quieren borrar datos sensibles (auditoría médica).
 Se quiere mantener coherencia entre "turno agendado" y "consulta registrada". */

CREATE TRIGGER trg_PreventDeleteTurnoAtendido
ON Turno
INSTEAD OF DELETE
AS
BEGIN
    SET NOCOUNT ON;

    -- 1. Turnos que tienen consulta no se deja borrar
    INSERT INTO AuditoriaTurnosCancelados
        (TurnoID, PacienteID, ProfesionalID, Motivo)
    SELECT d.TurnoID,
           d.PacienteID,
           d.ProfesionalID,
           'Intento de eliminación bloqueado: el turno tiene una consulta registrada.'
    FROM deleted d, Consulta c
    WHERE d.TurnoID = c.TurnoID;  

    -- 2. Turnos SIN consulta se eliminan normalmente
    DELETE FROM Turno
    WHERE TurnoID IN (
        SELECT d.TurnoID 
        FROM deleted d
        WHERE NOT EXISTS (
            SELECT 1 
            FROM Consulta c 
            WHERE c.TurnoID = d.TurnoID
        )
    );
END;
GO







