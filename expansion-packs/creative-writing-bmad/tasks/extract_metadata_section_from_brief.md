```yaml
task:
  name: Extraer Sección de Metadatos del Brief
  description: Extrae la sección completa de metadatos de un brief inicial.
  elicit: false
```

# Tarea: extract_metadata_section_from_brief

Esta tarea guía al agente en la extracción de la sección completa de metadatos de un brief inicial de la obra.

## Objetivo

Parsear el contenido del brief inicial y devolver el texto completo de la sección `## Metadata` para su uso en tareas subsiguientes.

## Instrucciones para el Agente

1.  **Recibir Input:**
    - `brief_content`: El contenido completo del brief inicial (ej. `docs/briefs/initial_brief.md`).

2.  **Extraer Sección de Metadatos:**
    - Analiza el `brief_content`.
    - Localiza el inicio de la sección `## Metadata`.
    - Extrae todo el texto que se encuentra debajo de este encabezado hasta el siguiente encabezado de nivel superior (`##`) o hasta el final del documento.

3.  **Salida de la Tarea:**
    - La tarea debe devolver una salida:
      - `metadata_content`: El texto completo de la sección `## Metadata`.
