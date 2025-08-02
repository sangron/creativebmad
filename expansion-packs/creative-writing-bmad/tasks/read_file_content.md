# Tarea: read_file_content

Esta tarea lee el contenido de un archivo especificado por su ruta.

## Objetivo

Proporcionar el contenido de un archivo como salida para que pueda ser utilizado por otros pasos del workflow.

## Instrucciones para el Agente

1.  **Recibir la Ruta del Archivo:**
    - La tarea recibirá un `input` con la clave `file_path` que contendrá la ruta absoluta al archivo a leer.

2.  **Leer el Contenido del Archivo:**
    - Utiliza la herramienta `read_file` para obtener el contenido del archivo especificado.

3.  **Proporcionar el Contenido como Salida:**
    - La salida de esta tarea debe ser el contenido completo del archivo leído.
