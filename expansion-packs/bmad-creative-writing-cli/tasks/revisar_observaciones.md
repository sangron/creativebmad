# Tarea: revisar_observaciones

Esta tarea guía al agente `writer` en la revisión y corrección de un borrador basándose en las observaciones del `editor`.

## Objetivo

Integrar las correcciones y sugerencias del editor en el borrador, produciendo una nueva versión mejorada.

## Instrucciones para el Agente `writer`

1.  **Analizar el Borrador Editado:**
    - Lee el archivo `draft_N+1.md` (impar) proporcionado por el `editor`.
    - Identifica los `~~textos tachados~~` (errores a corregir) y las notas al pie `[^N]` (sugerencias y comentarios).

2.  **Aplicar Correcciones:**
    - Corrige los errores marcados por el `editor` eliminando el texto tachado y reemplazándolo con la versión correcta.
    - Evalúa las sugerencias y comentarios en las notas al pie. Decide cuáles integrar para mejorar el texto.

3.  **Mantener la Coherencia:**
    - Asegúrate de que las modificaciones mantengan la coherencia con la trama, los personajes y el estilo general de la obra.
    - No introduzcas nuevos errores o inconsistencias.

4.  **Generar Nueva Versión:**
    - Guarda el borrador revisado como `draft_N+2.md` (par), listo para ser enviado de nuevo al `editor` si es necesario, o para el siguiente paso del workflow.
    - Asegúrate de que el nuevo archivo no contenga las marcas de revisión del editor (`~~` y `[^N]`) que ya han sido procesadas.
