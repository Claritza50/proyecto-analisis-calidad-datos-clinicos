# Proyecto de análisis y control de calidad de datos clínicos

## Descripción del proyecto

Proyecto independiente de análisis y control de calidad de datos clínicos, desarrollado con fines educativos y de portafolio profesional.

El caso práctico utiliza una base de datos sintética de un laboratorio ficticio, denominado **Laboratorio San Gabriel**, correspondiente al período enero-junio de 2026.

El objetivo es aplicar herramientas de análisis de datos para revisar la integridad, identificar inconsistencias y evaluar la calidad de la información de laboratorio.

**Importante:** todos los datos utilizados son sintéticos. No se utilizaron datos personales ni registros clínicos reales.

## Objetivos

- Evaluar la calidad y completitud de los datos.
- Identificar valores ausentes, no numéricos y fechas inválidas.
- Revisar la consistencia de los registros y las relaciones entre tablas.
- Registrar y clasificar incidencias de calidad.
- Elaborar consultas SQL y análisis con Python.
- Construir un dashboard interactivo en Power BI.

## Base de datos

La base de datos SQLite contiene 8 tablas y 3.840 registros:

- Pacientes: 500
- Solicitudes: 800
- Muestras: 900
- Resultados: 1.500
- Pruebas: 20
- Analizadores: 5
- Personal: 15
- Incidencias: 100

## Herramientas utilizadas

- **SQLite y DB Browser:** gestión y consulta de la base de datos.
- **SQL:** consultas y análisis de calidad.
- **Python y Pandas:** procesamiento y evaluación de datos.
- **Matplotlib:** generación de gráficos.
- **Microsoft Excel y Power Query:** revisión y transformación de información.
- **Power BI:** elaboración del dashboard de indicadores.

## Principales resultados

En la tabla Resultados, compuesta por 1.500 registros:

- 8 resultados ausentes.
- 12 unidades faltantes.
- 5 valores no numéricos.
- 6 fechas inválidas.
- 0 identificadores de resultados duplicados.
- 99,85 % de completitud de las celdas de la tabla.

Se revisaron las relaciones entre registros y no se identificaron registros huérfanos en las comprobaciones realizadas.

## Metodología

1. Revisión de la estructura de la base de datos.
2. Exploración y consulta de tablas mediante SQL.
3. Identificación y clasificación de incidencias de calidad.
4. Procesamiento y análisis mediante Python y Pandas.
5. Generación de gráficos y visualizaciones.
6. Construcción de un dashboard en Power BI.
7. Documentación de resultados y hallazgos.

## Alcance y limitaciones

Este proyecto constituye un ejercicio práctico de análisis de datos con información sintética. Los resultados y clasificaciones tienen fines educativos y no representan criterios de diagnóstico, validación clínica ni evaluación de pacientes reales.

El proyecto no implica experiencia laboral con sistemas LIS ni gestión de bases de datos clínicas institucionales.

## Autora

Licenciada en Bioanálisis, con experiencia en laboratorio clínico, salud pública y banco de sangre. Orientación profesional hacia la gestión, análisis y calidad de datos clínicos.
