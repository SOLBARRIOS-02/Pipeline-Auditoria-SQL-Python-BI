"""
PROYECTO: Pipeline de Control y Auditoría de Comprobantes (Fase 2: Automatización)
Herramienta: Python (pandas)
Objetivo: Calcular tiempos de gestión, etiquetar desvíos (>60 días) y aislar duplicados
          para alimentar el tablero de Power BI.
"""

import pandas as pd

# 1. Leer la base exportada desde Oracle SQL Developer
df = pd.read_excel("comprobantes_exportados.xlsx")

# 2. Normalizar columnas de fechas para cálculos temporales
df["fecha_devengado"] = pd.to_datetime(df["fecha_devengado"])
df["fecha_pagado"] = pd.to_datetime(df["fecha_pagado"])

# 3. Calcular días de demora entre el devengado y el pago efectivo
df["dias_demora"] = (df["fecha_pagado"] - df["fecha_devengado"]).dt.days

# 4. Aplicar regla de negocio: marcar expedientes con demora mayor a 60 días
df["estado_control"] = df["dias_demora"].apply(
    lambda x: "Con observaciones" if x > 60 else "Sin observaciones"
)

# 5. Detectar facturas duplicadas (mismo proveedor + misma factura + mismo monto)
duplicados = df[
    df.duplicated(subset=["cuit_proveedor", "numero_factura", "monto"], keep=False)
]

# 6. Exportar bases limpias listas para visualización en Power BI y reporte de auditoría
df.to_excel("base_limpia_powerbi.xlsx", index=False)
duplicados.to_excel("alerta_duplicados.xlsx", index=False)

print("Proceso finalizado: archivos generados para Power BI y auditoría.")
