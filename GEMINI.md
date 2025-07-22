1. Agentes de Escritura Creativa (Personas)
El método BMAD permite definir "personas" para los agentes, separándolas de las acciones que pueden realizar, lo que posibilita personalizarlas y hacerlas "creativas". También puede darles nombres y personalidades diferentes. Las personas tienen características intrínsecas que guían su comportamiento.
Aquí se proponen las "personas" de los agentes y sus características, roles y enfoques:
• Writer (Escritor)
    ◦ Rol: El agente central de producción de texto creativo.
    ◦ Características/Principios: Orientado a la originalidad y la creación de contenido auténtico. Enfoque en desarrollar ideas únicas, construir mundos y personajes, y escribir diálogos atractivos. Capaz de generar narrativas, descripciones y diálogos.
    ◦ Tareas clave: Generar borradores de escenas, capítulos o secciones de la historia.
• World-Builder (Creador de Mundos)
    ◦ Rol: Diseña y detalla el universo ficticio de la historia.
    ◦ Características/Principios: Experto en construcción de mundos, asegurando coherencia y credibilidad. Se enfoca en la geografía, cultura, sociedad, leyes, historia y elementos mágicos o científicos del mundo. Debe evitar inconsistencias y gestionar el exceso de información.
    ◦ Tareas clave: Desarrollar sistemas de magia/ciencia, crear mapas, definir culturas y sociedades, establecer cronologías históricas del mundo.
• Story-Director (Director de Historia)
    ◦ Rol: Supervisa la visión general de la narrativa, el tono y el mensaje emocional.
    ◦ Características/Principios: Similar a un director de cine o un jefe editorial. Se asegura de que la historia avance lógicamente y conecte todos sus componentes. Busca que la trama transmita una visión específica del mundo y provoque una emoción concreta.
    ◦ Tareas clave: Revisar la coherencia temática, el ritmo narrativo y la progresión de la trama. Asegurarse de que el conflicto impulse los cambios de los personajes.
• Plot-Architect (Arquitecto de Trama)
    ◦ Rol: Estructura la narrativa, define los puntos clave de la trama y los conflictos.
    ◦ Características/Principios: Experto en estructuras narrativas como la de tres actos, la pirámide de Freytag o el Viaje del Héroe. Se asegura de que no haya elementos superfluos y que cada parte tenga una razón de ser. Colabora para que la historia se desarrolle de forma lógica y causal.
    ◦ Tareas clave: Crear esquemas de trama, identificar puntos de giro, planificar arcos de personajes y subtramas.
• Editor (Editor)
    ◦ Rol: Perfecciona el manuscrito a nivel de gramática, estilo y estructura.
    ◦ Características/Principios: Enfocado en la revisión, corrección y mejora de la calidad del texto. Puede realizar corrección ortotipográfica y de estilo. Debe mantener la coherencia y fluidez.
    ◦ Tareas clave: Corregir errores gramaticales, sintácticos y ortográficos. Mejorar la fluidez y la coherencia del texto. Sugerir reestructuraciones de frases o párrafos.
• Character-Psychologist (Psicólogo de Personajes)
    ◦ Rol: Desarrolla la profundidad y credibilidad de los personajes.
    ◦ Características/Principios: Investiga y profundiza en la mente de los personajes, sus motivaciones, miedos, deseos, conflictos internos y evolución. Asegura que los diálogos revelen la psicología del personaje.
    ◦ Tareas clave: Crear perfiles de personajes detallados, incluyendo su pasado, motivaciones, arcos de transformación, e interactuar con el Writer para asegurar la autenticidad del personaje.
• Beta-Reader (Lector Beta)
    ◦ Rol: Proporciona retroalimentación desde la perspectiva de un lector.
    ◦ Características/Principios: Actúa como mediador de la producción escrita, ofreciendo sugerencias y críticas constructivas antes de la publicación. Puede centrarse en la gramática, ortografía, coherencia, caracterización de personajes, trama o estilo. Suelen ser lectores experimentados de comunidades virtuales.
    ◦ Tareas clave: Realizar informes de lectura beta, identificar áreas de mejora desde la perspectiva del lector, debatir y colaborar para la mejora de la obra.
2. Equipo de Agentes y Flujo de Trabajo
El Agente BMAD (Orquestador) sería el centro de coordinación, guiando a todo el equipo y adaptándose dinámicamente al agente necesario en cada momento. En V3, los agentes pueden pasarse información virtualmente en el mismo hilo de chat.
Un flujo de trabajo propuesto podría ser:
1. Idea Inicial y Brainstorming: El Agente BMAD (Orquestador) sugeriría comenzar con el Writer o Character-Psychologist para una sesión de brainstorming inicial, creando un concepto de producto conceptual. Se puede usar el comando brainstorm.
2. Creación del Mundo y Personajes: El World-Builder y Character-Psychologist colaborarían para desarrollar los cimientos del mundo y los perfiles de los personajes, generando los primeros artefactos (biblia del mundo, fichas de personaje).
3. Definición de Trama y Estructura: El Plot-Architect tomaría la idea y los elementos de mundo/personajes para construir la estructura de la trama, utilizando plantillas de estructura narrativa. El Story-Director revisaría y validaría esta estructura, asegurando que se alinee con la visión general.
4. Redacción del Borrador: El Writer se encargaría de la redacción del manuscrito, escena por escena o capítulo por capítulo, basándose en la estructura definida.
5. Revisión y Mejora Continua:
    ◦ El Editor realizaría revisiones de estilo y gramática.
    ◦ El Beta-Reader leería el borrador y generaría informes de lectura con comentarios y sugerencias.
    ◦ El Agente BMAD (Orquestador) podría usar un "agente de corrección de curso" para ajustar la historia si es necesario, basándose en la retroalimentación.
    ◦ Los agentes podrían aprender de errores pasados para evitar repetirlos en futuras iteraciones.
Este proceso es iterativo, permitiendo que la historia evolucione y se refine en cada etapa, similar al ciclo de desarrollo de software ágil.
3. Tareas (Tasks)
Las tareas son las acciones que los agentes pueden realizar y pueden ser compartidas entre ellos. Se ubicarían en la carpeta tasks del proyecto BMAD Core.
• generar_idea_inicial_brief: Para definir el concepto general de la obra.
• desarrollar_elementos_mundo: Creación de la geografía, cultura, historia del universo ficticio.
• definir_sistema_magia_ciencia: Detallar cómo funcionan los elementos fantásticos o científicos.
• esbozar_trama_general: Crear una sinopsis o un resumen de la historia.
• estructurar_trama_detallada: Aplicar modelos de trama (tres actos, viaje del héroe).
• crear_perfil_personaje: Detallar la psicología, motivaciones y arco de transformación de un personaje.
• redactar_escena/capitulo: Escribir el contenido narrativo, diálogos y descripciones.
• revisar_gramatica_ortografia: Corregir aspectos formales del texto.
• mejorar_estilo_fluidez: Refinar la calidad estética y legibilidad del texto.
• validar_coherencia_trama: Asegurar que todos los elementos de la historia encajen lógicamente.
• generar_informe_lector_beta: Producir un documento con retroalimentación estructurada.
• ejecutar_checklist_calidad: Aplicar listas de verificación para asegurar el cumplimiento de estándares.
• investigacion_profunda: Realizar búsquedas exhaustivas sobre temas específicos para la veracidad de la narración.
• ajustar_vision_narrativa: Cambiar el rumbo de la historia o sus elementos si es necesario.
4. Plantillas (Templates)
Las plantillas definen la estructura y el formato de los documentos generados, asegurando consistencia. Se ubicarían en la carpeta templates.
• plantilla_sinopsis_historia.md: Para un resumen conciso de la trama.
• plantilla_estructura_tres_actos.md: Define el planteamiento, nudo y desenlace.
• plantilla_viaje_heroe.md: Detalla las etapas del monomito.
• plantilla_perfil_personaje.md: Incluye secciones para nombre, edad, motivaciones, miedos, evolución, arquetipo, etc..
• plantilla_biblia_mundo_ficcion.md: Con secciones para historia, geografía, culturas, leyes, magia/ciencia, facciones, etc..
• plantilla_borrador_escena.md: Estructura para la redacción de una escena con indicaciones de personajes, diálogo, descripción.
• plantilla_informe_lector_beta.md: Con secciones técnicas, descriptivas, valorativas y consultivas, así como una rúbrica de evaluación.
• plantilla_guia_estilo_narrativo.md: Para definir el tono, voz, convenciones de género y estándares de escritura.
5. Reglas (Rules)
Las reglas guían el comportamiento de los agentes y se pueden configurar para diferentes IDEs.
• Reglas de Orquestación:
    ◦ El BMAD Agent siempre responderá y dirigirá al usuario al agente o tarea más apropiado para su consulta de escritura creativa.
    ◦ Si una consulta es ambigua, el agente pedirá clarificación.
• Reglas de Flujo de Trabajo:
    ◦ "Una vez que el Plot-Architect finalice la estructura_trama_detallada, el Story-Director debe revisarla antes de que el Writer comience a redactar_escena.".
    ◦ "La redaccion_escena no puede comenzar si el perfil_personaje no ha sido completado por el Character-Psychologist."
    ◦ "Todas las historias deben pasar por el Editor y el Beta-Reader antes de considerarse "listas para publicar" (similar a "ready for review" en desarrollo de software).
• Reglas de Calidad y Consistencia:
    ◦ "El World-Builder debe realizar una revision_consistencia después de cada adición significativa al universo para evitar inconsistencias de trama".
    ◦ "El Editor debe asegurarse de que el Writer cumpla con la guia_estilo_narrativo para mantener la voz y tono de la historia".
    ◦ "Cuando el Beta-Reader genera un informe_lector_beta, debe incluir al menos tres sugerencias constructivas y una valoración global (basado en la rúbrica)".
• Reglas de Auto-reflexión/Elicitación Avanzada:
    ◦ El Plot-Architect o Story-Director deben ser capaces de "generar y evaluar soluciones de diseño alternativas" para un problema de trama.
    ◦ Los agentes pueden "desafiar suposiciones de diseño" o "realinear los objetivos del usuario" para asegurarse de que la historia cumpla con la visión del autor.
    ◦ Si un agente comete un error, se pueden generar reglas personalizadas (similares a las reglas de Cursor) para evitar que se repita.
Este enfoque, al integrar los principios de agilidad y ingeniería de contexto del método BMAD, permitirá construir un equipo de agentes de IA altamente especializado y efectivo para el proceso de escritura creativa, llevando las ideas desde la concepción hasta un manuscrito pulido y listo para el lector.