-- =============================================================================
-- PROYECTO: Pipeline de Control y Auditoría de Comprobantes (Fase 1: Extracción)
-- Motor: Oracle SQL (SQL Developer)
-- Objetivo: Detección de desvíos, deuda pendiente y facturas duplicadas
-- =============================================================================

-- 1. Filtrado de comprobantes de alto monto por unidad administrativa y tipo
SELECT 
    expediente,
    codigo_unidad,
    tipo_comprobante,
    cuit_proveedor,
    monto,
    fecha_devengado,
    fecha_pagado
FROM comprobantes_gestion
WHERE codigo_unidad = 100
  AND tipo_comprobante = 'ORDEN_PAGO'
  AND monto > 500000;


-- 2. Detección de deuda flotante o expedientes demorados (Devengado sin pago)
SELECT 
    expediente,
    codigo_unidad,
    cuit_proveedor,
    monto,
    fecha_devengado,
    TRUNC(SYSDATE) - TRUNC(fecha_devengado) AS dias_demora_actual
FROM comprobantes_gestion
WHERE fecha_devengado >= TO_DATE('01/01/2026', 'DD/MM/YYYY')
  AND fecha_pagado IS NULL
ORDER BY fecha_devengado ASC;


-- 3. Resumen ejecutivo por unidad y tipo de comprobante (Equivalente a Tabla Dinámica)
SELECT 
    codigo_unidad,
    tipo_comprobante,
    COUNT(expediente) AS cantidad_tramites,
    SUM(NVL(monto, 0)) AS monto_total
FROM comprobantes_gestion
WHERE EXTRACT(YEAR FROM fecha_devengado) = 2026
GROUP BY codigo_unidad, tipo_comprobante
ORDER BY monto_total DESC;


-- 4. Auditoría de duplicados o fraccionamiento (Mismo proveedor, factura y monto)
SELECT 
    cuit_proveedor,
    numero_factura,
    monto,
    COUNT(*) AS veces_registrada
FROM comprobantes_gestion
GROUP BY cuit_proveedor, numero_factura, monto
HAVING COUNT(*) > 1;


-- 5. Cruce con tabla maestra de organismos (LEFT JOIN en sintaxis Oracle)
SELECT 
    c.expediente,
    c.codigo_unidad,
    o.nombre_unidad,
    c.monto
FROM comprobantes_gestion c
LEFT JOIN maestro_unidades o 
    ON c.codigo_unidad = o.codigo_unidad
WHERE c.monto > 1000000;
