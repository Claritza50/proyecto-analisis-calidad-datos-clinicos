-- =====================================================
-- PROYECTO: ANALISIS DE DATOS CLINICOS
-- BASE: Laboratorio Clinico San Gabriel
-- PERIODO: Enero - Junio 2026
-- HERRAMIENTA: SQLite
-- DATOS: Sinteticos para fines educativos
-- =====================================================


-- =====================================================
-- BLOQUE 1. INVENTARIO GENERAL DE TABLAS
-- Objetivo: verificar el volumen de registros.
-- =====================================================

SELECT 'Pacientes' AS tabla, COUNT(*) AS registros
FROM Pacientes

UNION ALL

SELECT 'Solicitudes', COUNT(*) FROM Solicitudes

UNION ALL

SELECT 'Muestras', COUNT(*) FROM Muestras

UNION ALL

SELECT 'Resultados', COUNT(*) FROM Resultados

UNION ALL

SELECT 'Pruebas', COUNT(*) FROM Pruebas

UNION ALL

SELECT 'Analizadores', COUNT(*) FROM Analizadores

UNION ALL

SELECT 'Personal', COUNT(*) FROM Personal

UNION ALL

SELECT 'Incidencias', COUNT(*) FROM Incidencias;


-- =====================================================
-- BLOQUE 2. UNICIDAD DE IDENTIFICADORES
-- =====================================================

SELECT
    COUNT(*) AS total_registros,
    COUNT(DISTINCT id_resultado) AS identificadores_unicos,
    COUNT(*) - COUNT(DISTINCT id_resultado) AS posibles_duplicados
FROM Resultados;


-- =====================================================
-- BLOQUE 3. COMPLETITUD DE RESULTADOS
-- =====================================================

SELECT
    COUNT(*) AS total_registros,
    COUNT(resultado) AS resultados_registrados,
    COUNT(unidad) AS unidades_registradas,
    COUNT(fecha_resultado) AS fechas_registradas,
    COUNT(id_muestra) AS muestras_referenciadas,
    COUNT(id_prueba) AS pruebas_referenciadas
FROM Resultados;
-- =====================================================
-- BLOQUE 4. IDENTIFICACION DE VALORES NO NUMERICOS
-- =====================================================

SELECT
    id_resultado,
    resultado,
    typeof(resultado) AS tipo_dato
FROM Resultados
WHERE
    resultado IS NOT NULL
    AND typeof(resultado) <> 'real';


-- =====================================================
-- BLOQUE 5. IDENTIFICACION DE FECHAS INVALIDAS
-- =====================================================

SELECT
    id_resultado,
    fecha_resultado,
    DATE(fecha_resultado) AS fecha_convertida
FROM Resultados
WHERE
    fecha_resultado IS NOT NULL
    AND DATE(fecha_resultado) IS NULL;


-- =====================================================
-- BLOQUE 6. RESULTADOS Y MUESTRAS
-- Integridad referencial
-- =====================================================

SELECT
    r.id_resultado,
    r.id_muestra
FROM Resultados r
LEFT JOIN Muestras m
    ON r.id_muestra = m.id_muestra
WHERE m.id_muestra IS NULL;


-- =====================================================
-- BLOQUE 7. RESULTADOS Y PRUEBAS
-- Integridad referencial
-- =====================================================

SELECT
    r.id_resultado,
    r.id_prueba
FROM Resultados r
LEFT JOIN Pruebas p
    ON r.id_prueba = p.id_prueba
WHERE p.id_prueba IS NULL;


-- =====================================================
-- BLOQUE 8. RESULTADOS Y ANALIZADORES
-- Integridad referencial
-- =====================================================

SELECT
    r.id_resultado,
    r.id_analizador
FROM Resultados r
LEFT JOIN Analizadores a
    ON r.id_analizador = a.id_analizador
WHERE a.id_analizador IS NULL;


-- =====================================================
-- BLOQUE 9. RESULTADOS Y PERSONAL
-- Integridad referencial
-- =====================================================

SELECT
    r.id_resultado,
    r.id_personal_validacion
FROM Resultados r
LEFT JOIN Personal p
    ON r.id_personal_validacion = p.id_personal
WHERE p.id_personal IS NULL;
-- =====================================================
-- BLOQUE 10. SOLICITUDES Y PACIENTES
-- =====================================================

SELECT
    s.id_solicitud,
    s.id_paciente
FROM Solicitudes s
LEFT JOIN Pacientes p
    ON s.id_paciente = p.id_paciente
WHERE p.id_paciente IS NULL;


-- =====================================================
-- BLOQUE 11. MUESTRAS Y SOLICITUDES
-- =====================================================

SELECT
    m.id_muestra,
    m.id_solicitud
FROM Muestras m
LEFT JOIN Solicitudes s
    ON m.id_solicitud = s.id_solicitud
WHERE s.id_solicitud IS NULL;


-- =====================================================
-- BLOQUE 12. INCIDENCIAS Y RESULTADOS
-- =====================================================

SELECT
    i.id_incidencia,
    i.id_resultado
FROM Incidencias i
LEFT JOIN Resultados r
    ON i.id_resultado = r.id_resultado
WHERE r.id_resultado IS NULL;
-- =====================================================
-- BLOQUE 13. DISTRIBUCION DE ESTADOS DE VALIDACION
-- =====================================================

SELECT
    estado_validacion,
    COUNT(*) AS cantidad,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM Resultados),
        2
    ) AS porcentaje
FROM Resultados
GROUP BY estado_validacion
ORDER BY cantidad DESC;


-- =====================================================
-- BLOQUE 14. RESULTADOS POR ANALIZADOR
-- =====================================================

SELECT
    a.nombre_analizador,
    COUNT(r.id_resultado) AS total_resultados
FROM Resultados r
INNER JOIN Analizadores a
    ON r.id_analizador = a.id_analizador
GROUP BY a.nombre_analizador
ORDER BY total_resultados DESC;


-- =====================================================
-- BLOQUE 15. PENDIENTES POR ANALIZADOR
-- =====================================================

SELECT
    a.nombre_analizador,
    COUNT(*) AS total_resultados,
    SUM(
        CASE
            WHEN r.estado_validacion = 'Pendiente'
            THEN 1
            ELSE 0
        END
    ) AS resultados_pendientes,
    ROUND(
        SUM(
            CASE
                WHEN r.estado_validacion = 'Pendiente'
                THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS porcentaje_pendiente
FROM Resultados r
INNER JOIN Analizadores a
    ON r.id_analizador = a.id_analizador
GROUP BY a.nombre_analizador
ORDER BY porcentaje_pendiente DESC;
-- =====================================================
-- BLOQUE 16. EVOLUCION MENSUAL DE RESULTADOS PENDIENTES
-- Se excluyen las fechas invalidas.
-- =====================================================

SELECT
    STRFTIME('%Y-%m', fecha_resultado) AS mes,
    COUNT(*) AS total_resultados,
    SUM(
        CASE
            WHEN estado_validacion = 'Pendiente'
            THEN 1
            ELSE 0
        END
    ) AS pendientes,
    ROUND(
        SUM(
            CASE
                WHEN estado_validacion = 'Pendiente'
                THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS porcentaje_pendiente
FROM Resultados
WHERE DATE(fecha_resultado) IS NOT NULL
GROUP BY STRFTIME('%Y-%m', fecha_resultado)
ORDER BY mes;


-- =====================================================
-- BLOQUE 17. DISTRIBUCION DE RESULTADOS POR PRUEBA
-- =====================================================

SELECT
    p.nombre_prueba,
    COUNT(r.id_resultado) AS total_resultados
FROM Resultados r
INNER JOIN Pruebas p
    ON r.id_prueba = p.id_prueba
GROUP BY p.nombre_prueba
ORDER BY total_resultados DESC;


-- =====================================================
-- BLOQUE 18. RESULTADOS PENDIENTES POR PRUEBA
-- =====================================================

SELECT
    p.nombre_prueba,
    COUNT(*) AS total_resultados,
    SUM(
        CASE
            WHEN r.estado_validacion = 'Pendiente'
            THEN 1
            ELSE 0
        END
    ) AS pendientes,
    ROUND(
        SUM(
            CASE
                WHEN r.estado_validacion = 'Pendiente'
                THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS porcentaje_pendiente
FROM Resultados r
INNER JOIN Pruebas p
    ON r.id_prueba = p.id_prueba
GROUP BY p.nombre_prueba
ORDER BY porcentaje_pendiente DESC;
-- =====================================================
-- BLOQUE 19. CLASIFICACION DE RESULTADOS NUMERICOS
-- Se excluyen resultados ausentes y no numericos.
-- =====================================================

SELECT
    CASE
        WHEN CAST(r.resultado AS REAL) < p.limite_inferior
            THEN 'BAJO'
        WHEN CAST(r.resultado AS REAL) > p.limite_superior
            THEN 'ALTO'
        ELSE 'DENTRO DE RANGO'
    END AS clasificacion,
    COUNT(*) AS cantidad
FROM Resultados r
INNER JOIN Pruebas p
    ON r.id_prueba = p.id_prueba
WHERE
    r.resultado IS NOT NULL
    AND typeof(r.resultado) IN ('integer', 'real')
GROUP BY clasificacion
ORDER BY cantidad DESC;
-- =====================================================
-- BLOQUE 20. DISTRIBUCION POR TIPO DE INCIDENCIA
-- =====================================================

SELECT
    tipo_incidencia,
    COUNT(*) AS cantidad,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM Incidencias),
        2
    ) AS porcentaje
FROM Incidencias
GROUP BY tipo_incidencia
ORDER BY cantidad DESC, tipo_incidencia;


-- =====================================================
-- BLOQUE 21. DISTRIBUCION POR ESTADO DE INCIDENCIA
-- =====================================================

SELECT
    estado_incidencia,
    COUNT(*) AS cantidad,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM Incidencias),
        2
    ) AS porcentaje
FROM Incidencias
GROUP BY estado_incidencia
ORDER BY cantidad DESC;
-- =====================================================
-- BLOQUE 22. COBERTURA DE INCIDENCIAS
-- =====================================================

SELECT
    COUNT(*) AS total_resultados,
    COUNT(DISTINCT r.id_resultado) AS resultados_distintos,
    COUNT(DISTINCT i.id_resultado) AS resultados_con_incidencia,
    COUNT(DISTINCT r.id_resultado)
        - COUNT(DISTINCT i.id_resultado)
        AS resultados_sin_incidencia,
    ROUND(
        COUNT(DISTINCT i.id_resultado) * 100.0
        / COUNT(DISTINCT r.id_resultado),
        2
    ) AS porcentaje_con_incidencia
FROM Resultados r
LEFT JOIN Incidencias i
    ON r.id_resultado = i.id_resultado;
	-- =====================================================
-- BLOQUE 23. DISTRIBUCION MENSUAL DE INCIDENCIAS
-- =====================================================

SELECT
    STRFTIME('%Y-%m', fecha_deteccion) AS mes,
    COUNT(*) AS total_incidencias
FROM Incidencias
GROUP BY STRFTIME('%Y-%m', fecha_deteccion)
ORDER BY mes;
-- =====================================================
-- BLOQUE 24. FECHAS INVALIDAS EN INCIDENCIAS
-- =====================================================

SELECT
    id_incidencia,
    fecha_deteccion,
    DATE(fecha_deteccion) AS fecha_convertida
FROM Incidencias
WHERE
    fecha_deteccion IS NOT NULL
    AND DATE(fecha_deteccion) IS NULL;


-- =====================================================
-- BLOQUE 25. INCIDENCIAS POR DIA
-- =====================================================

SELECT
    DATE(fecha_deteccion) AS fecha,
    COUNT(*) AS total_incidencias
FROM Incidencias
GROUP BY DATE(fecha_deteccion)
ORDER BY fecha;


-- =====================================================
-- BLOQUE 26. TIPO DE INCIDENCIA POR ESTADO
-- =====================================================

SELECT
    tipo_incidencia,
    estado_incidencia,
    COUNT(*) AS cantidad
FROM Incidencias
GROUP BY
    tipo_incidencia,
    estado_incidencia
ORDER BY
    tipo_incidencia,
    estado_incidencia;