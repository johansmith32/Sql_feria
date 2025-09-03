USE Feria;
DELIMITER $$

CREATE PROCEDURE reportes(IN tipoReporte INT)
BEGIN
    -- Reporte 1
    IF tipoReporte = 1 THEN
        SELECT f.nombre_feria, f.ciudad, f.fecha_inicio, f.fecha_fin, COUNT(DISTINCT v.id_visitante) AS Visitantes, COUNT(DISTINCT p.id_pabellon) AS Pabellones, COUNT(DISTINCT s.id_stand) AS Stands, COUNT(DISTINCT c.id_charla) AS Charlas FROM Feria f LEFT JOIN Visitante v ON f.id_feria = v.id_feria LEFT JOIN Pabellones p ON f.id_feria = p.id_feria LEFT JOIN Stands s ON p.id_pabellon = s.id_pabellon LEFT JOIN Charlas c ON f.id_feria = c.id_feria WHERE f.id_feria = 1 GROUP BY f.id_feria, f.nombre_feria, f.ciudad, f.fecha_inicio, f.fecha_fin;

    -- Reporte 2
    ELSEIF tipoReporte = 2 THEN
        SELECT f.nombre_feria, f.ciudad, p.nombre_pabellon, s.nombre_stand, c.tema AS tema_charla, c.duracion AS duracion_charla FROM feria f LEFT JOIN pabellones p ON f.id_feria = p.id_feria LEFT JOIN stands s ON p.id_pabellon = s.id_pabellon LEFT JOIN charlas c ON f.id_feria = c.id_feria WHERE f.id_feria = 3;

    -- Reporte 3
    ELSEIF tipoReporte = 3 THEN
        SELECT f.nombre_feria AS Feria, p.nombre_producto AS Producto, s.nombre_stand AS Stand, pb.nombre_pabellon AS Pabellon, i.nombre_institucion AS Proveedor FROM Feria f INNER JOIN Productos p ON f.id_feria = p.id_feria INNER JOIN Institucion i ON p.id_institucion =i.id_institucion INNER JOIN Exhibicion e ON p.id_producto = e.id_producto INNER JOIN Stands s ON e.id_stand = s.id_stand INNER JOIN Pabellones pb ON s.id_pabellon = pb.id_pabellon WHERE f.id_feria=2;
    END IF;
END$$

DELIMITER ;
