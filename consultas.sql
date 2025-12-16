USE parking_lot;


-- CONSULTA 1: Listado de todos los usuarios del sistema con todos sus datos
SELECT 
    u.id_usuario AS 'ID Usuario',
    td.nombre AS 'Tipo Documento',
    u.numero_documento AS 'Número Documento',
    u.nombre_completo AS 'Nombre Completo',
    u.email AS 'Email',
    u.celular AS 'Celular',
    u.fotografia AS 'Fotografía',
    tu.nombre AS 'Tipo Usuario',
    u.estado AS 'Estado',
    u.fecha_registro AS 'Fecha Registro',
    u.fecha_actualizacion AS 'Fecha Actualización'
FROM Usuario u
INNER JOIN TipoDocumento td ON u.id_tipo_documento = td.id_tipo_documento
INNER JOIN TipoUsuario tu ON u.id_tipo_usuario = tu.id_tipo_usuario
ORDER BY u.id_usuario;

-- CONSULTA 2: Listado de todos los vehículos con datos del propietario
SELECT 
    v.id_vehiculo AS 'ID Vehículo',
    v.placa AS 'Placa',
    v.color AS 'Color',
    m.nombre AS 'Marca',
    v.modelo AS 'Modelo',
    v.estado AS 'Estado Vehículo',
    v.fecha_registro AS 'Fecha Registro',
    u.id_usuario AS 'ID Propietario',
    u.numero_documento AS 'Doc Propietario',
    u.nombre_completo AS 'Nombre Propietario',
    u.email AS 'Email Propietario',
    u.celular AS 'Celular Propietario'
FROM Vehiculo v
INNER JOIN Marca m ON v.id_marca = m.id_marca
INNER JOIN Usuario u ON v.id_propietario = u.id_usuario
ORDER BY v.id_vehiculo;

-- CONSULTA 3: Listar todas las entradas al parqueadero con fecha, hora y vehículo
SELECT 
    e.id_entrada AS 'ID Entrada',
    e.fecha_entrada AS 'Fecha Entrada',
    e.hora_entrada AS 'Hora Entrada',
    e.fecha_hora_entrada AS 'Fecha/Hora Completa',
    v.placa AS 'Placa Vehículo',
    v.color AS 'Color',
    m.nombre AS 'Marca',
    v.modelo AS 'Modelo',
    u.nombre_completo AS 'Propietario',
    p.nombre AS 'Puerta Acceso',
    o.nombre_completo AS 'Operador Registro',
    e.observaciones AS 'Observaciones'
FROM Entrada e
INNER JOIN Vehiculo v ON e.id_vehiculo = v.id_vehiculo
INNER JOIN Marca m ON v.id_marca = m.id_marca
INNER JOIN Usuario u ON v.id_propietario = u.id_usuario
INNER JOIN PuertaAcceso p ON e.id_puerta = p.id_puerta
INNER JOIN Usuario o ON e.id_operador = o.id_usuario
ORDER BY e.fecha_hora_entrada DESC;

-- CONSULTA 4: Listar todas las salidas del parqueadero con fecha, hora y vehículo
SELECT 
    s.id_salida AS 'ID Salida',
    s.fecha_salida AS 'Fecha Salida',
    s.hora_salida AS 'Hora Salida',
    s.fecha_hora_salida AS 'Fecha/Hora Completa',
    v.placa AS 'Placa Vehículo',
    v.color AS 'Color',
    m.nombre AS 'Marca',
    v.modelo AS 'Modelo',
    u.nombre_completo AS 'Propietario',
    p.nombre AS 'Puerta Salida',
    s.tiempo_permanencia AS 'Tiempo Permanencia',
    o.nombre_completo AS 'Operador Registro',
    s.observaciones AS 'Observaciones'
FROM Salida s
INNER JOIN Vehiculo v ON s.id_vehiculo = v.id_vehiculo
INNER JOIN Marca m ON v.id_marca = m.id_marca
INNER JOIN Usuario u ON v.id_propietario = u.id_usuario
INNER JOIN PuertaAcceso p ON s.id_puerta = p.id_puerta
INNER JOIN Usuario o ON s.id_operador = o.id_usuario
ORDER BY s.fecha_hora_salida DESC;

-- CONSULTA 5: Listar todas las incidencias del parqueadero
SELECT 
    i.id_incidencia AS 'ID Incidencia',
    i.codigo_incidencia AS 'Código',
    i.fecha_incidencia AS 'Fecha',
    i.hora_incidencia AS 'Hora',
    i.fecha_hora_incidencia AS 'Fecha/Hora Completa',
    ti.nombre AS 'Tipo Incidencia',
    v.placa AS 'Placa Vehículo',
    v.color AS 'Color',
    m.nombre AS 'Marca',
    v.modelo AS 'Modelo',
    u.nombre_completo AS 'Propietario',
    u.celular AS 'Celular Propietario',
    r.nombre_completo AS 'Reportado Por',
    i.descripcion AS 'Descripción',
    i.estado AS 'Estado'
FROM Incidencia i
INNER JOIN TipoIncidencia ti ON i.id_tipo_incidencia = ti.id_tipo_incidencia
INNER JOIN Vehiculo v ON i.id_vehiculo = v.id_vehiculo
INNER JOIN Marca m ON v.id_marca = m.id_marca
INNER JOIN Usuario u ON v.id_propietario = u.id_usuario
INNER JOIN Usuario r ON i.id_usuario_reporta = r.id_usuario
ORDER BY i.fecha_hora_incidencia DESC;

-- CONSULTA 6: Total de vehículos que no ingresarán en un día determinado por pico y placa
-- Ejemplo: Para un día Lunes
SELECT 
    'Lunes' AS 'Día Consultado',
    COUNT(DISTINCT v.id_vehiculo) AS 'Total Vehículos Restringidos',
    GROUP_CONCAT(DISTINCT rp.ultimo_digito_placa ORDER BY rp.ultimo_digito_placa SEPARATOR ', ') AS 'Dígitos Restringidos'
FROM RestriccionPlaca rp
LEFT JOIN Vehiculo v ON RIGHT(v.placa, 1) = rp.ultimo_digito_placa
WHERE rp.dia_semana = 'Lunes' 
  AND rp.estado = 'activo'
  AND v.estado = 'activo';

-- Consulta detallada de vehículos restringidos para un día específico
SELECT 
    'Lunes' AS 'Día Consultado',
    v.placa AS 'Placa',
    v.color AS 'Color',
    m.nombre AS 'Marca',
    v.modelo AS 'Modelo',
    RIGHT(v.placa, 1) AS 'Último Dígito',
    u.nombre_completo AS 'Propietario',
    u.celular AS 'Celular'
FROM Vehiculo v
INNER JOIN Marca m ON v.id_marca = m.id_marca
INNER JOIN Usuario u ON v.id_propietario = u.id_usuario
INNER JOIN RestriccionPlaca rp ON RIGHT(v.placa, 1) = rp.ultimo_digito_placa
WHERE rp.dia_semana = 'Lunes'
  AND rp.estado = 'activo'
  AND v.estado = 'activo'
ORDER BY v.placa;

-- CONSULTA 7: Total de celdas ocupadas por día determinado
-- Ejemplo: Para la fecha 2025-01-18
SELECT 
    '2025-01-18' AS 'Fecha Consultada',
    COUNT(DISTINCT oc.id_celda) AS 'Total Celdas Ocupadas',
    (SELECT COUNT(*) FROM Celda WHERE estado != 'mantenimiento') AS 'Total Celdas Disponibles',
    ROUND((COUNT(DISTINCT oc.id_celda) * 100.0 / 
          (SELECT COUNT(*) FROM Celda WHERE estado != 'mantenimiento')), 2) AS 'Porcentaje Ocupación'
FROM OcupacionCelda oc
WHERE DATE(oc.fecha_hora_inicio) <= '2025-01-18'
  AND (DATE(oc.fecha_hora_fin) >= '2025-01-18' OR oc.fecha_hora_fin IS NULL);

-- Detalle de celdas ocupadas en un día específico
SELECT 
    c.codigo_celda AS 'Código Celda',
    a.nombre AS 'Área',
    a.piso_nivel AS 'Piso/Nivel',
    tc.nombre AS 'Tipo Celda',
    v.placa AS 'Placa Vehículo',
    u.nombre_completo AS 'Propietario',
    oc.fecha_hora_inicio AS 'Hora Inicio',
    oc.fecha_hora_fin AS 'Hora Fin',
    CASE 
        WHEN oc.fecha_hora_fin IS NULL THEN 'Ocupado'
        ELSE 'Finalizado'
    END AS 'Estado'
FROM OcupacionCelda oc
INNER JOIN Celda c ON oc.id_celda = c.id_celda
INNER JOIN Area a ON c.id_area = a.id_area
INNER JOIN TipoCelda tc ON c.id_tipo_celda = tc.id_tipo_celda
INNER JOIN Vehiculo v ON oc.id_vehiculo = v.id_vehiculo
INNER JOIN Usuario u ON v.id_propietario = u.id_usuario
WHERE DATE(oc.fecha_hora_inicio) <= '2025-01-18'
  AND (DATE(oc.fecha_hora_fin) >= '2025-01-18' OR oc.fecha_hora_fin IS NULL)
ORDER BY c.codigo_celda;

-- CONSULTA 8: Celdas más usadas en un lapso de tiempo
-- Ejemplo: Del 2025-01-15 al 2025-01-20
SELECT 
    c.codigo_celda AS 'Código Celda',
    a.nombre AS 'Área',
    a.piso_nivel AS 'Piso/Nivel',
    tc.nombre AS 'Tipo Celda',
    COUNT(oc.id_ocupacion) AS 'Veces Ocupada',
    MIN(oc.fecha_hora_inicio) AS 'Primera Ocupación',
    MAX(oc.fecha_hora_inicio) AS 'Última Ocupación'
FROM OcupacionCelda oc
INNER JOIN Celda c ON oc.id_celda = c.id_celda
INNER JOIN Area a ON c.id_area = a.id_area
INNER JOIN TipoCelda tc ON c.id_tipo_celda = tc.id_tipo_celda
WHERE oc.fecha_hora_inicio BETWEEN '2025-01-15 00:00:00' AND '2025-01-20 23:59:59'
GROUP BY c.id_celda, c.codigo_celda, a.nombre, a.piso_nivel, tc.nombre
ORDER BY COUNT(oc.id_ocupacion) DESC, c.codigo_celda
LIMIT 10;

-- Detalle completo de uso de celdas en el período
SELECT 
    c.codigo_celda AS 'Código Celda',
    a.nombre AS 'Área',
    COUNT(oc.id_ocupacion) AS 'Total Usos',
    GROUP_CONCAT(DISTINCT v.placa ORDER BY v.placa SEPARATOR ', ') AS 'Vehículos que la usaron',
    ROUND(AVG(TIMESTAMPDIFF(MINUTE, oc.fecha_hora_inicio, oc.fecha_hora_fin)) / 60, 2) AS 'Promedio Horas Ocupación'
FROM OcupacionCelda oc
INNER JOIN Celda c ON oc.id_celda = c.id_celda
INNER JOIN Area a ON c.id_area = a.id_area
INNER JOIN Vehiculo v ON oc.id_vehiculo = v.id_vehiculo
WHERE oc.fecha_hora_inicio BETWEEN '2025-01-15 00:00:00' AND '2025-01-20 23:59:59'
  AND oc.fecha_hora_fin IS NOT NULL
GROUP BY c.id_celda, c.codigo_celda, a.nombre
ORDER BY COUNT(oc.id_ocupacion) DESC;

-- CONSULTA 9: Vehículos que más usan el parqueadero
SELECT 
    v.placa AS 'Placa',
    v.color AS 'Color',
    m.nombre AS 'Marca',
    v.modelo AS 'Modelo',
    u.nombre_completo AS 'Propietario',
    u.celular AS 'Celular',
    COUNT(DISTINCT e.id_entrada) AS 'Total Entradas',
    COUNT(DISTINCT s.id_salida) AS 'Total Salidas',
    MIN(e.fecha_hora_entrada) AS 'Primera Entrada',
    MAX(e.fecha_hora_entrada) AS 'Última Entrada',
    ROUND(AVG(TIMESTAMPDIFF(MINUTE, e.fecha_hora_entrada, s.fecha_hora_salida)) / 60, 2) AS 'Promedio Horas Estancia'
FROM Vehiculo v
INNER JOIN Marca m ON v.id_marca = m.id_marca
INNER JOIN Usuario u ON v.id_propietario = u.id_usuario
INNER JOIN Entrada e ON v.id_vehiculo = e.id_vehiculo
LEFT JOIN Salida s ON e.id_entrada = s.id_entrada
GROUP BY v.id_vehiculo, v.placa, v.color, m.nombre, v.modelo, u.nombre_completo, u.celular
ORDER BY COUNT(DISTINCT e.id_entrada) DESC;

-- Top 5 vehículos más frecuentes
SELECT 
    v.placa AS 'Placa',
    m.nombre AS 'Marca',
    v.modelo AS 'Modelo',
    u.nombre_completo AS 'Propietario',
    COUNT(e.id_entrada) AS 'Veces Ingresado'
FROM Entrada e
INNER JOIN Vehiculo v ON e.id_vehiculo = v.id_vehiculo
INNER JOIN Marca m ON v.id_marca = m.id_marca
INNER JOIN Usuario u ON v.id_propietario = u.id_usuario
GROUP BY v.id_vehiculo, v.placa, m.nombre, v.modelo, u.nombre_completo
ORDER BY COUNT(e.id_entrada) DESC
LIMIT 5;

-- CONSULTA 10: Horas y días que más se ocupa en su totalidad el parqueadero

-- Análisis por día de la semana
SELECT 
    DAYNAME(e.fecha_entrada) AS 'Día Semana',
    DATE(e.fecha_entrada) AS 'Fecha',
    COUNT(DISTINCT e.id_vehiculo) AS 'Vehículos Ingresados',
    COUNT(DISTINCT oc.id_celda) AS 'Celdas Ocupadas',
    (SELECT COUNT(*) FROM Celda WHERE estado != 'mantenimiento') AS 'Total Celdas',
    ROUND((COUNT(DISTINCT oc.id_celda) * 100.0 / 
          (SELECT COUNT(*) FROM Celda WHERE estado != 'mantenimiento')), 2) AS 'Porcentaje Ocupación'
FROM Entrada e
LEFT JOIN OcupacionCelda oc ON e.id_entrada = oc.id_entrada
GROUP BY DATE(e.fecha_entrada), DAYNAME(e.fecha_entrada)
ORDER BY COUNT(DISTINCT oc.id_celda) DESC;

-- Análisis por hora del día
SELECT 
    HOUR(e.hora_entrada) AS 'Hora',
    COUNT(e.id_entrada) AS 'Total Entradas',
    COUNT(DISTINCT e.fecha_entrada) AS 'Días con Entradas',
    ROUND(COUNT(e.id_entrada) / COUNT(DISTINCT e.fecha_entrada), 2) AS 'Promedio Entradas por Día'
FROM Entrada e
GROUP BY HOUR(e.hora_entrada)
ORDER BY COUNT(e.id_entrada) DESC;

-- Horas pico (mayor ocupación)
SELECT 
    DATE(oc.fecha_hora_inicio) AS 'Fecha',
    HOUR(oc.fecha_hora_inicio) AS 'Hora',
    COUNT(DISTINCT oc.id_celda) AS 'Celdas Ocupadas',
    (SELECT COUNT(*) FROM Celda WHERE estado != 'mantenimiento') AS 'Total Celdas',
    ROUND((COUNT(DISTINCT oc.id_celda) * 100.0 / 
          (SELECT COUNT(*) FROM Celda WHERE estado != 'mantenimiento')), 2) AS 'Porcentaje Ocupación'
FROM OcupacionCelda oc
GROUP BY DATE(oc.fecha_hora_inicio), HOUR(oc.fecha_hora_inicio)
HAVING COUNT(DISTINCT oc.id_celda) >= (SELECT COUNT(*) FROM Celda WHERE estado != 'mantenimiento') * 0.8
ORDER BY COUNT(DISTINCT oc.id_celda) DESC, DATE(oc.fecha_hora_inicio), HOUR(oc.fecha_hora_inicio);

-- Días con ocupación completa o casi completa (>90%)
SELECT 
    DATE(oc.fecha_hora_inicio) AS 'Fecha',
    DAYNAME(oc.fecha_hora_inicio) AS 'Día Semana',
    MAX(ocupacion_por_hora.celdas_ocupadas) AS 'Máximo Celdas Ocupadas',
    (SELECT COUNT(*) FROM Celda WHERE estado != 'mantenimiento') AS 'Total Celdas',
    ROUND((MAX(ocupacion_por_hora.celdas_ocupadas) * 100.0 / 
          (SELECT COUNT(*) FROM Celda WHERE estado != 'mantenimiento')), 2) AS 'Porcentaje Máximo Ocupación'
FROM (
    SELECT 
        DATE(fecha_hora_inicio) AS fecha,
        HOUR(fecha_hora_inicio) AS hora,
        COUNT(DISTINCT id_celda) AS celdas_ocupadas
    FROM OcupacionCelda
    GROUP BY DATE(fecha_hora_inicio), HOUR(fecha_hora_inicio)
) AS ocupacion_por_hora
INNER JOIN OcupacionCelda oc ON DATE(oc.fecha_hora_inicio) = ocupacion_por_hora.fecha
GROUP BY DATE(oc.fecha_hora_inicio), DAYNAME(oc.fecha_hora_inicio)
HAVING ROUND((MAX(ocupacion_por_hora.celdas_ocupadas) * 100.0 / 
          (SELECT COUNT(*) FROM Celda WHERE estado != 'mantenimiento')), 2) >= 90
ORDER BY MAX(ocupacion_por_hora.celdas_ocupadas) DESC;

-- CONSULTAS ADICIONALES ÚTILES

SELECT 
    'Total Usuarios' AS 'Métrica',
    COUNT(*) AS 'Valor'
FROM Usuario WHERE estado = 'activo'
UNION ALL
SELECT 
    'Total Vehículos',
    COUNT(*)
FROM Vehiculo WHERE estado = 'activo'
UNION ALL
SELECT 
    'Total Celdas',
    COUNT(*)
FROM Celda WHERE estado != 'mantenimiento'
UNION ALL
SELECT 
    'Total Entradas Registradas',
    COUNT(*)
FROM Entrada
UNION ALL
SELECT 
    'Total Incidencias',
    COUNT(*)
FROM Incidencia;