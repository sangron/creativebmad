## Descripción del Directorio

Este directorio contiene "Smith", un framework de lenguaje natural para el desarrollo de software asistido por IA y tareas creativas. El framework está diseñado para ser "primero en lenguaje natural", lo que significa que los agentes, las tareas y los flujos de trabajo se definen en inglés sencillo utilizando archivos Markdown y YAML, sin código de programación en el núcleo.

El sistema se basa en un agente de IA central llamado "Smith", que es un experto en ingeniería de prompts y automatización de flujos de trabajo. Smith ejecuta flujos de trabajo compuestos por tareas modulares y reutilizables para realizar acciones complejas.

El proyecto está organizado en un framework central y "paquetes de expansión" que proporcionan capacidades especializadas para diferentes dominios. El directorio `creative-writing` es un ejemplo de dicho paquete de expansión, que proporciona un conjunto de agentes y herramientas para la escritura profesional.

## Conceptos Clave

*   **Agentes:** Los agentes son personas con experiencia específica (por ejemplo, `Escritor`, `Editor`, `Programador`). Se definen en archivos `.md` y se pueden asignar a tareas específicas dentro de un flujo de trabajo.
*   **Tareas:** Las tareas son procedimientos paso a paso que siguen los agentes. Se definen en archivos `.md` y están diseñadas para ser genéricas y reutilizables.
*   **Flujos de trabajo:** Los flujos de trabajo son archivos YAML que definen una secuencia de pasos e interacciones de agentes para un proyecto o tarea específicos. Actúan como una guía estratégica para el agente Smith.
*   **Plantillas:** Las plantillas son archivos YAML estructurados que definen el resultado de una tarea. Contienen metadatos, configuración del flujo de trabajo y una jerarquía de secciones con instrucciones para la generación de contenido.
*   **Base de conocimiento:** El directorio `knowledge_base` contiene archivos `.md` y `.yaml` que almacenan información y datos a los que los agentes pueden hacer referencia, como especificaciones técnicas, arquetipos de personajes o técnicas de escritura.

## Uso

La forma principal de interactuar con el sistema es ejecutando flujos de trabajo utilizando el comando `inicia`.

**Comando:**

```
inicia {nombre_workflow} [argumentos]
```

*   `{nombre_workflow}`: El nombre del archivo de flujo de trabajo (sin la extensión `.yaml`).
*   `[argumentos]`: Pares clave-valor opcionales requeridos por el flujo de trabajo.

**Ejemplo:**

Para ejecutar el flujo de trabajo `optimizar_prompt`, usarías el siguiente comando:

```
inicia optimizar_prompt prompt_usuario="un gato negro con sombrero de mago"
```

## Paquete de Expansión de Escritura Creativa

El paquete de expansión `creative-writing` proporciona un conjunto completo de herramientas para la escritura profesional, que incluye:

*   **Agentes:** Un equipo de agentes especializados, que incluye un `Escritor`, `Editor`, `Lector-Beta`, `Director-de-Historia`, `Arquitecto-de-Trama`, `Psicólogo-de-Personajes` y `Constructor-de-Mundos`.
*   **Flujos de trabajo:** Un conjunto de flujos de trabajo para todo el proceso de escritura creativa, desde la generación inicial de ideas hasta la revisión final.
*   **Flujo de trabajo iterativo:** El paquete se basa en un flujo de trabajo iterativo que simula un equipo de escritura profesional, con fases claras para la planificación, producción y revisión.

El paquete `creative-writing` es un buen ejemplo de cómo se puede ampliar el framework de Smith para admitir una amplia gama de tareas complejas basadas en el conocimiento.

## Gemini Added Memories
- Lenguaje: `YAML` (workflows), `PowerShell` (scripting)
- Framework: `smith` framework, `mcp playwright`
- Base de Datos: Filesystem (`.md`, `.yaml`, `.png`, `.json`)
- Tipo de Proyecto: `single`
## End of Gemini Added Memories

--- End of Context from: GEMINI.md ---

