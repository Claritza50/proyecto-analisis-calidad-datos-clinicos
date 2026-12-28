import sqlite3
import pandas as pd
import numpy as np
import matplotlib.pyplot as plt
ruta_bd = r"C:\Users\CLARI\OneDrive\PROYECTO_ANALISTA_DATOS_CLINICOS\02_BASE_ DE _DATOS\Laboratorio_proyecto.db"

conexion = sqlite3.connect(ruta_bd)

df_resultados = pd.read_sql_query(
    "SELECT * FROM Resultados;",
    conexion
)

df_pruebas = pd.read_sql_query(
    "SELECT * FROM Pruebas;",
    conexion
)
df_analisis = df_resultados.merge(
    df_pruebas[
        ["id_prueba", "nombre_prueba",
         "limite_inferior", "limite_superior"]
    ],
    on="id_prueba",
    how="left",
    validate="many_to_one"
)
df_analisis["resultado_numerico"] = pd.to_numeric(
    df_analisis["resultado"],
    errors="coerce"
)
df_analisis["resultado_numerico"] = pd.to_numeric(
    df_analisis["resultado"],
    errors="coerce"
)
condiciones = [
    df_analisis["resultado"].isnull(),
    df_analisis["resultado_numerico"].isnull(),
    df_analisis["resultado_numerico"] < df_analisis["limite_inferior"],
    df_analisis["resultado_numerico"] > df_analisis["limite_superior"]
]

categorias = [
    "RESULTADO AUSENTE",
    "VALOR NO NUMERICO",
    "BAJO",
    "ALTO"
]
df_analisis["clasificacion"] = np.select(
    condiciones,
    categorias,
    default="DENTRO DE RANGO"
)

print(df_analisis["clasificacion"].value_counts())
resumen_clasificacion = (
    df_analisis["clasificacion"]
    .value_counts()
    .rename_axis("clasificacion")
    .reset_index(name="cantidad")
)

resumen_clasificacion["porcentaje"] = (
    resumen_clasificacion["cantidad"] / len(df_analisis) * 100
)

print(resumen_clasificacion)
resumen_pruebas = (
    df_analisis.groupby(["nombre_prueba", "clasificacion"])
    .size()
    .unstack(fill_value=0)
)

print(resumen_pruebas)
resumen_porcentajes = (
    resumen_pruebas
    .div(resumen_pruebas.sum(axis=1), axis=0)
    * 100
)

print(resumen_porcentajes.round(2).to_string())
# GRAFICO 1: RESULTADOS ALTOS
fig, ax = plt.subplots(figsize=(10, 7))

resumen_porcentajes["ALTO"].sort_values().plot(
    kind="barh",
    ax=ax,
    title="Porcentaje de resultados ALTOS por prueba"
)

ax.set_xlabel("Porcentaje (%)")
ax.set_ylabel("Prueba")

fig.tight_layout()

fig.savefig(
    r"C:\Users\CLARI\OneDrive\PROYECTO_ANALISTA_DATOS_CLINICOS\06_RESULTADOS\grafico_resultados_altos.png",
    dpi=300,
    bbox_inches="tight"
)

plt.show()


# GRAFICO 2: RESULTADOS BAJOS
plt.figure(figsize=(10, 7))

fig, ax = plt.subplots(figsize=(10, 7))

resumen_porcentajes["BAJO"].sort_values().plot(
    kind="barh",
    ax=ax,
    title="Porcentaje de resultados BAJOS por prueba"
)

ax.set_xlabel("Porcentaje (%)")
ax.set_ylabel("Prueba")

fig.tight_layout()

fig.savefig(
    r"C:\Users\CLARI\OneDrive\PROYECTO_ANALISTA_DATOS_CLINICOS\06_RESULTADOS\grafico_resultados_bajos.png",
    dpi=300,
    bbox_inches="tight"
)

plt.show()

fig, ax = plt.subplots(figsize=(10, 7))

resumen_porcentajes["VALOR NO NUMERICO"].sort_values().plot(
    kind="barh",
    ax=ax,
    title="Porcentaje de VALORES NO NUMERICOS por prueba"
)

ax.set_xlabel("Porcentaje (%)")
ax.set_ylabel("Prueba")

fig.tight_layout()

fig.savefig(
    r"C:\Users\CLARI\OneDrive\PROYECTO_ANALISTA_DATOS_CLINICOS\06_RESULTADOS\grafico_valores_no_numericos.png",
    dpi=300,
    bbox_inches="tight"
)

plt.show()

fig, ax = plt.subplots(figsize=(10, 7))

resumen_porcentajes["RESULTADO AUSENTE"].sort_values().plot(
    kind="barh",
    ax=ax,
    title="Porcentaje de resultados ausentes por prueba"
)

ax.set_xlabel("Porcentaje (%)")
ax.set_ylabel("Prueba")

fig.tight_layout()

fig.savefig(
    r"C:\Users\CLARI\OneDrive\PROYECTO_ANALISTA_DATOS_CLINICOS\06_RESULTADOS\grafico_resultados_ausentes.png",
    dpi=300,
    bbox_inches="tight"
)

plt.show()
