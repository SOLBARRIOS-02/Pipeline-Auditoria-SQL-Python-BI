# 🔄 Pipeline de Control y Auditoría de Datos (Oracle SQL + Python + Power BI)

Proyecto integral (*End-to-End*) de extracción, limpieza automatizada y visualización de datos administrativos y contables para la detección temprana de desvíos, deuda pendiente y registros duplicados.

## 🏗️ Arquitectura del flujo de trabajo

1. **Extracción y filtrado pesado (`01_extraccion_auditoria_oracle.sql`):**
   * Consultas en **Oracle SQL** utilizando funciones específicas del motor (`TO_DATE`, `SYSDATE`, `TRUNC`, `NVL`, `FETCH FIRST`), cruces con `LEFT JOIN` y detección de registros duplicados mediante `GROUP BY` + `HAVING COUNT(*) > 1`.
2. **Limpieza y reglas de control (`02_limpieza_y_control_pandas.py`):**
   * Automatización en **Python (`pandas`)** que procesa la exportación de SQL, calcula tiempos de gestión entre fechas (`to_datetime`), clasifica expedientes según umbrales de demora (`> 60 días`) y aísla alertas de duplicados en archivos listos para reporte.
3. **Visualización ejecutiva (Power BI):**
   * Diseño de tablero interactivo conectado a la base depurada con segmentadores por unidad, tarjetas de KPI (monto total auditado), gráfico de anillos (% de expedientes con observaciones) y ranking de tiempos promedio de pago.

## 🛠️ Tecnologías aplicadas

* **Bases de datos:** Oracle SQL (SQL Developer)
* **Programación:** Python 3 (`pandas`, `openpyxl`)
* **Business Intelligence:** Microsoft Power BI
