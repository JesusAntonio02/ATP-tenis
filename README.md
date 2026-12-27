# ATP Tenis (2000–2026) — Análisis de rendimiento y resultados

Proyecto de análisis de datos enfocado en explorar patrones, evolución histórica y factores asociados al rendimiento en partidos oficiales de la ATP.



## Resumen

El objetivo de este proyecto es transformar datos históricos de tenis profesional en preguntas accionables: identificar en qué condiciones rinden mejor ciertos jugadores, cómo ha cambiado el circuito con el tiempo y qué variables ayudan a explicar el resultado de un partido.

## Dataset

- **Periodo del archivo original:** 01/03/2000 al 19/04/2026.
- **Volumen y granularidad:** 67,572 registros (1 registro = 1 partido).
- **Variables clave:** nombres de los jugadores, año del partido, torneo, superficie (según disponibilidad en el análisis) y puesto en el ranking de ambos participantes.

## Herramientas

- **Excel:** inspección inicial, detección rápida de anomalías evidentes y transformaciones ligeras.
- **Power Query:** limpieza profunda, tipado y estandarización del dataset para garantizar confiabilidad.
- **SQL:** consultas de auditoría durante la limpieza para validar tipos de datos, nulos y coherencia por columna.
- **DAX:** creación de medidas paraKPIs, comparativas y visualizaciones en el reporte.

## Limpieza y preparación de datos

El archivo original requirió un trabajo sustancial antes de modelar:

- **Codificación (encoding):** detección y corrección de caracteres corruptos.
- **Estandarización:** unificación de variantes en nombres de jugadores y torneos.
- **Valores faltantes / ceros:** columnas como `Pts_1` y `Pts_2` presentaron valores inexistentes, por lo que se excluyeron por completo del análisis.
- **Fechas:** se detectaron desfases a nivel de día en buena parte de los registros; se descartó la fecha exacta como criterio principal y se conservó el **año** como dimensión temporal.

## Análisis y preguntas clave

Se evalúa cómo se relacionan el ranking, el torneo, la superficie y el periodo histórico con los desenlaces:

- ¿Qué jugadores han tenido mayor dominio a lo largo del tiempo?
- ¿Cómo ha evolucionado el rendimiento de un jugador?
- ¿Qué jugadores tienen mayor porcentaje de victorias?
- ¿Qué tan frecuente es que gane el jugador favorito?
- ¿Existe relación entre ranking y probabilidad de victoria?
- ¿Qué jugadores rinden por encima de lo esperado según su ranking?
- ¿Qué jugadores dominan en cada superficie?
- ¿Ha cambiado la competitividad del circuito con el tiempo?

## Previsualización

![Vista previa del dashboard ATP Tenis](imagen_2026-12-22_203604121.png)



## Resultados clave

- A nivel global del conjunto analizado, el ranking por sí solo no garantiza una ventaja aplastante: la distribución observada se acerca a **53 %** para el jugador mejor rankeado frente a **47 %** para el de peor ranking (revisa la etiqueta si en tu borrador invertiste los términos).
- Esta brecha depende fuertemente de la diferencia de puestos entre rivales y del contexto del partido.


## Estructura del proyecto

## Como explorar el proyecto



## Limitaciones y próximos pasos

- Documentar el filtro exacto de años y el tratamiento de retiros/W.O. en las medidas DAX.
- Añadir una sección con la estructura de carpetas del repositorio (datos crudos/limpios, consultas SQL y `.pbix`).
