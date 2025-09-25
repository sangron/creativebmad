# Plan de Workflow: Generación de Storyboard Interactivo

## Objetivo General
Crear un workflow (`generar_storyboard.yaml`) que, para una escena dada, genere una lista de planos (shot list) y prepare los activos visuales para una aplicación web de composición. Posteriormente, utilizará esta composición para generar el panel de storyboard final a través de un proceso de image-to-image.

---

## Fase 1: Análisis de Escena y Creación de la "Shot List"

Esta fase se centra en la planificación cinematográfica. El agente Smith, actuando como Director, desglosará la escena y definirá cómo se filmará.

-   **[ ] Tarea 1: Diseñar el workflow `analizar_escena.yaml`.**
    -   **Principio de Diseño:** El workflow debe ser atómico y procesar **una sola escena a la vez** para permitir la ejecución en paralelo. Un proceso orquestador externo (ej. un script de shell) será responsable de lanzar múltiples instancias de este workflow, una para cada escena del guion.
    -   **Input:** Un identificador único de la escena (ej. `ESCENA_1` o el encabezado `EXT. BOSQUE - DÍA`).
    -   **Agente:** `Smith` (actuando como Director/Cinematógrafo).
    -   **Proceso:**
        1.  Localizar y leer el "chunk" de la escena correspondiente del guion (`docs/guion/draft.md` o `draft-bkp.md`).
        2.  Leer los artefactos de soporte (`docs/guion/cast.md`, `docs/guion/escenarios.md`).
        3.  Basándose en la acción y el diálogo de la escena, definir una secuencia de planos (shot list) que la narren visualmente.
        4.  Para cada plano, especificar:
            -   **ID de Plano:** (ej. `E1_P1`, `E1_P2`).
            -   **Tipo de Plano:** (Ej: Establishing Shot, Medium Shot, Close-up).
            -   **Ángulo:** (Ej: Low Angle, High Angle, Eye-level).
            -   **Movimiento de Cámara:** (Ej: Static, Pan Right, Dolly In).
            -   **Descripción de la Acción:** ¿Qué sucede en este plano?
            -   **Personajes en Plano:** Lista de personajes visibles.
    -   **Output (Artefacto Único):** Generar un archivo **único y autocontenido** por cada escena analizada. Por ejemplo, `docs/storyboards/escena_1_shot_list.md`. Este archivo será la única entrada necesaria para la Fase 2.

---

## Fase 2: Composición Visual Asistida por Web App

Esta fase es el puente entre la planificación y la generación. Preparará los datos para la herramienta web y luego la usará para crear una imagen de composición.

-   **[ ] Tarea 2: Crear paso "Preparar Composición" en `generar_storyboard.yaml`.**
    -   **Input:** La `shot_list` de la Fase 1.
    -   **Agente:** `Smith` (actuando como Artista de Storyboard).
    -   **Proceso (por cada plano en la shot list):**
        1.  Identificar los activos visuales necesarios:
            -   Imagen de referencia del escenario.
            -   Imágenes de referencia de cada personaje en el plano.
            -   (Opcional) Imágenes de props/elementos clave.
        2.  Generar un "boceto de composición": Una descripción textual o un simple SVG/JSON que indique la posición relativa de los personajes y elementos en el encuadre. (Ej: `{ "personaje": "Max", "posicion": "izquierda" }, { "personaje": "Zy", "posicion": "derecha" }`).
    -   **Output:** Un objeto JSON o un archivo temporal que contenga las URLs de las imágenes de referencia y el boceto de composición para un plano específico.

-   **[ ] Tarea 3: Crear paso "Generar Screenshot de Composición" en `generar_storyboard.yaml`.**
    -   **Input:** El output de la Tarea 2.
    -   **Herramienta:** `mcp playwright`.
    -   **Proceso:**
        1.  Ejecutar un script de Playwright que:
            a.  Abra la aplicación web de composición.
            b.  Cargue las imágenes de referencia (escenario, personajes) en el grid de la app.
            c.  Utilice el "boceto de composición" para dibujar o colocar los elementos en el canvas de la app.
            d.  Tome un screenshot de la composición final.
    -   **Output:** La ruta a la imagen del screenshot (ej. `temp/escena_X_plano_Y_composicion.png`).

---

## Fase 3: Generación Final del Panel de Storyboard

Esta fase utiliza la composición visual como una guía fuerte para el modelo de IA, asegurando que el resultado final respete la distribución de elementos definida por el director.

-   **[ ] Tarea 4: Crear paso "Generar Panel Final" en `generar_storyboard.yaml`.**
    -   **Input:**
        -   El screenshot de la composición (`temp/escena_X_plano_Y_composicion.png`).
        -   La descripción del plano de la `shot_list`.
    -   **Agente:** `Smith`.
    -   **Proceso:**
        1.  Construir un prompt de image-to-image.
            -   El prompt textual describirá la acción, la emoción y el estilo cinematográfico del plano.
            -   El screenshot servirá como imagen de entrada.
        2.  Llamar al workflow `optimizar_prompt.yaml` (adaptado para image-to-image, posiblemente usando `kontext.md` o similar).
        3.  Ejecutar la generación con el modelo adecuado (ej. `Kontext`).
    -   **Output:** La imagen final del panel de storyboard (ej. `docs/storyboards/escena_X/plano_Y.png`).

-   **[ ] Tarea 5: Actualizar Documentación.**
    -   **Proceso:** Actualizar el archivo `docs/storyboards/escena_X_shot_list.md` para incluir el enlace a la imagen final de cada plano.
