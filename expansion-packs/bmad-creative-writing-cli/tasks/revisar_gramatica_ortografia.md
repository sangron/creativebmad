# Tarea: revisar_gramatica_ortografia

Esta tarea guía al agente `editor` en la revisión exhaustiva de la gramática y ortografía de un texto.

## Objetivo

Identificar y marcar todos los errores gramaticales, ortográficos y de puntuación en un borrador, utilizando el formato de marcado acordado.

## Instrucciones para el Agente `editor`

1.  **Recibir el Borrador:**
    - Lee el archivo de borrador proporcionado (ej. `draft_N.md`).

2.  **Realizar Revisión Ortográfica y Gramatical:**
    - Examina el texto palabra por palabra, frase por frase, buscando:
      - Errores de ortografía.
      - Errores gramaticales (concordancia, tiempos verbales, etc.).
      - Errores de puntuación (comas, puntos, punto y coma, etc.).
      - Errores de sintaxis.

3.  **Marcar Errores:**
    - Utiliza el formato `~~texto incorrecto~~` para marcar el texto que debe ser corregido.
    - Si es necesario, añade una nota al pie `[^N]` para explicar la corrección o sugerir una alternativa, especialmente si la corrección implica un cambio de sentido o una decisión estilística.

4.  **Generar Borrador Revisado:**
    - Guarda el borrador con las marcas de revisión como `draft_N+1.md` (impar), listo para ser enviado al `writer`.
