### Guía Extensa de Ingeniería de Prompts y Configuración para Stable Diffusion XL (SDXL)

Este documento es una base de conocimiento exhaustiva diseñada para un agente de inteligencia artificial. Su objetivo es permitir al agente optimizar cualquier prompt de usuario para Stable Diffusion XL (SDXL) utilizando las mejores prácticas, y sugerir ajustes en la configuración del modelo. Se basa en información clave sobre la ingeniería de prompts y el comportamiento específico de SDXL.

#### 1. Principios Generales de la Ingeniería de Prompts para SDXL
Para lograr resultados óptimos con Stable Diffusion XL, es crucial entender que la elaboración de prompts es tanto un arte como una ciencia. SDXL es capaz de producir imágenes de calidad superior con mayor detalle y una mejor interpretación del texto en comparación con versiones anteriores como Stable Diffusion 1.5.
*   **Descomponer Descripciones en Palabras Clave**: Es fundamental evitar descripciones narrativas largas. En su lugar, concéntrate en **palabras clave cortas y precisas** que describan la escena con exactitud. Utiliza comas para separar los elementos individuales de la descripción.
  *   *Ejemplo*: "figura misteriosa, de pie, en un bosque iluminado por la luna, niebla, tonos azules, estilo impresionista, enfoque en la silueta, iluminación dramática, detalles nítidos, fotorrealista, ultra hd, 8k".
*   **Experimentar con Estilos y Perspectivas**: Fomenta la creatividad del modelo solicitando **diferentes estilos** (realista, abstracto, impresionista, anime, minimalista) y **perspectivas** (vista de pájaro, primera persona, macro) para aportar originalidad a tus imágenes.
*   **Enfocar en la Visualidad sobre la Narración Literal**: Para añadir un toque narrativo, incluye elementos que sugieran una historia sin describirla literalmente. Esto permite al modelo interpretar de manera creativa. Sugerencias simples como "dragón, montaña" pueden despertar la imaginación del modelo, especialmente con una **baja escala de guía de IA (CFG)**.
*   **Infunde Emociones en la Paleta**: Utiliza colores y estados de ánimo para dar a tus imágenes una **resonancia emocional**. Palabras como "tranquilamente misterioso" o "alegremente enigmático" pueden ser muy efectivas.
*   **Escribir en "Inglés Simplificado"**: Aunque las consultas sean en español, Stable Diffusion entiende mejor el inglés. Utiliza una versión más directa del inglés que sea más fácil de interpretar para el modelo.
*   **Refactorizar y Reorganizar el Prompt**: Si un prompt no funciona, en lugar de solo ajustarlo, reorganízalo completamente de acuerdo con las mejores prácticas.
*   **Concisión**: Los prompts más cortos a menudo tienen más probabilidades de generar fielmente lo que deseas. Idealmente, limita el prompt a un **máximo de 75 tokens**.
*   **Comenzar el Prompt Directamente**: Inicia tu prompt estableciendo directamente la escena o introduciendo la acción, sin preámbulos como "Imagina un" o "representa un". La IA no necesita tales instrucciones.
*   **Mencionar el Tipo de Imagen al Principio**: Siempre especifica el tipo de imagen (foto, pintura al óleo, acuarela, ilustración, caricatura, dibujo, vector, renderizado, etc.) al principio del prompt. Evita términos ambiguos como "una foto que captura a un hombre comiendo una manzana...".

#### 2. Anatomía de un Prompt para SDXL
Un prompt efectivo para SDXL puede estructurarse siguiendo una anatomía clara, que guía a la IA desde lo general a lo específico. La estructura recomendada es: **Tema, Imagen detallada, Descripción del entorno, Descripción del estado de ánimo/atmósfera, Estilo, Ejecución del estilo**.
*   **1. Tema**: Es la pieza central de tu imagen, exigiendo la atención del espectador y definiendo el mensaje principal.
  *   **Personaje**: Una persona o criatura, detallada con personalidad y contexto.
  *   **Objeto**: Cualquier objeto inanimado, grandioso o simple, con significado.
  *   **Escena**: El entorno más amplio que establece el escenario narrativo.
  *   **Acción**: Una ocurrencia dinámica que infunde vida en la imagen.
  *   **Emoción**: El sentimiento o la emoción que la imagen debe evocar.
  *   **Posición**: Arreglo espacial de los sujetos dentro de la escena.
*   **2. Imagen Detallada**: Enriquece el tema con detalles específicos y atractivos.
  *   **Ropa**: Describe la vestimenta con significado cultural o estilístico.
  *   **Expresión**: Transmite emociones a través del lenguaje corporal y facial.
  *   **Color y Textura**: Elige paletas y texturas para establecer el estado de ánimo.
  *   **Proporciones y Perspectiva**: Define la escala y el punto de vista.
  *   **Reflejos y Sombras**: Juegan con la luz, añadiendo realismo, profundidad y dimensión.
  *   **Interacciones**: Ilustra la relación entre diferentes elementos.
*   **3. Descripción del Entorno**: Crea el escenario detallando:
  *   **Interior/Exterior**: Especifica el entorno principal.
  *   **Paisaje**: Describe características geográficas o estructuras urbanas.
  *   **Clima y Hora del Día**: Establece la escena con condiciones atmosféricas (sol, lluvia, nieve, atardecer, amanecer).
  *   **Fondo y Primer Plano**: Agrega contexto y enfoque al tema.
  *   **Terreno**: El tipo de suelo o superficie.
  *   **Arquitectura**: Estructuras hechas por el hombre que añaden contexto.
  *   **Elementos Naturales**: Árboles, ríos, nubes.
*   **4. Estado de Ánimo/Atmósfera**: Evoca la respuesta emocional deseada describiendo:
  *   **Emoción y Energía**: El sentimiento general o la intensidad de la escena.
  *   **Tensión o Serenidad**: La naturaleza dramática o pacífica de la imagen.
  *   **Calidez/Frialdad, Brillo/Oscuridad**: Juegan con la temperatura y la luz para establecer el tono general.
*   **5. Estilo Artístico**: La elección estética que establece el tono visual.
  *   Desde **Anime a Fotográfico**: Dicta el nivel de realismo o estilización.
  *   Otros estilos: Cómic, Arte Fantástico, Low Poly, Pixel Art, Acuarela, Line Art, etc..
*   **6. Ejecución del Estilo**: Detalla los métodos y herramientas para dar vida a la visión.
  *   **Técnica de Ilustración**: Especifica métodos dibujados a mano o digitales.
  *   **Motor de Renderizado**: El software que convierte los prompts en visuales (ej. Blender).
  *   **Modelo/Configuración de Cámara**: Para quienes buscan un toque fotográfico.
  *   **Materiales**: Herramientas artísticas tradicionales o digitales.
  *   **Resolución, Iluminación y Tipos de Color**: Los toques finales que determinan la claridad, iluminación y paleta de colores.

*Ejemplo de prompt estructurado:* "Una bulliciosa ciudad futurista con rascacielos. Superficies lisas y metálicas con acentos de neón. Coches tejiendo a través del paisaje urbano. Una atmósfera eléctrica de innovación. Estética cyberpunk. Colores de neón vibrantes con contrastes nítidos.".

#### 3. Técnicas Específicas para Optimización de Prompts
Para maximizar la efectividad de tus prompts en SDXL, considera las siguientes técnicas:

##### 3.1. Uso de Palabras Clave y Descriptores
*   **Detalle Progresivo**: Comienza con una descripción general y avanza hacia detalles más específicos.
  *   *Correcto*: "Una bulliciosa escena de mercado medieval - en el centro, un puesto de frutas colorido, rebosante de productos frescos, manzanas brillando bajo el sol de la mañana.".
  *   *Incorrecto (salta a los detalles sin establecer la escena)*: "Una araña de cristal y un mapa del mundo sobre una mesa, en una habitación.".
*   **Descripciones Relativas/Espaciales**: Crucial para que la IA comprenda y genere imágenes con una posición y relaciones precisas entre los elementos en el espacio 3D.
  *   *Ejemplo*: "Un imponente faro se alza prominentemente en primer plano, su luz brillante contrasta con el cielo crepuscular, mientras que en el fondo, pequeños barcos salpican el horizonte.".
*   **Descriptores Específicos para Estilo y Contenido**: Utiliza términos precisos para guiar a la IA hacia la calidad de luz y la riqueza de la escena.
  *   *Ejemplo*: "Una impresionante pintura de paisaje de las Tierras Altas de Escocia durante la puesta de sol, con colores vibrantes y un cielo dramático.".
*   **Descripciones de Personajes sin Nombres Específicos**: Concéntrate en sus atributos, comportamiento y acciones para comunicar su esencia o apariencia. Evita nombres específicos que el modelo no reconocería.
  *   *Reemplazar*: "Jacob, con una mirada despreocupada y despeinada" con "un joven despreocupado con el pelo despeinado".
*   **Guía sobre el Enfoque de la Imagen**: Dirige a la IA para que se centre en los elementos más importantes. Esto se logra indicando el tamaño, la colocación (primer plano, plano medio, fondo) y el contraste/detalle para que destaquen.
  *   *Ejemplo*: "Un primer plano de una abeja polinizando un vibrante girasol, con un fondo desenfocado.".

##### 3.2. Ponderación (Weight Syntax)
*   **Aumentar la Influencia con Paréntesis y Números**: Utiliza paréntesis para aumentar la importancia de las palabras clave. Puedes añadir un número después de dos puntos para amplificar el efecto (ej., (palabra clave:1.2)).
  *   *Ejemplo*: "Un retrato de una joven ((sonriendo:1.1)) con pecas." La sonrisa y las pecas serán más pronunciadas.

##### 3.3. Prompts para Fotorrealismo con SDXL
La creación de personas y retratos realistas es uno de los usos más populares e impresionantes de SDXL.
*   **Palabras Clave Clave**: Para asegurar un renderizado fotográfico, utiliza simplemente las palabras clave **"foto"** o **"fotografía"** al principio del prompt.
  *   *Evita "fotorrealista"*: Esta palabra se utiliza para describir imágenes que *no* son fotos reales pero se parecen a ellas (ej. animación 3D, pintura), lo que puede generar resultados no deseados.
*   **Palabras Clave de Fotografía Específicas (para guiar aún más)**:
  *   **Iluminación**: Natural lighting, Rim lighting, Rembrandt lighting.
  *   **Cámaras**: shot with GoPro, Polaroid SX-70, Nikon D750.
  *   **Película/Procesado**: Kodachrome, Fujifilm Superia, Film grain.
  *   **Distancia Focal**: 15mm, 80mm, 200mm.
  *   **Encuadre**: Head and shoulders portrait, Extreme close up, Upper body, close-up, full body, down to the waist.
  *   **Otros términos**: Short Exposure, Medium depth of field, Defocused, enfoque, profundidad de campo, diafragma, exposición, balance de blancos.
*   **Detalles de Piel**: Las imperfecciones de la piel a menudo delatan las imágenes artificiales. Mejóralas con: skin pores, highly detailed skin, skin details. Para un realismo adicional, puedes mencionar defectos: skin blemished, freckles, wrinkles.
*   **Mirada del Sujeto**: Looking at viewer, Looking away, Looking up.
*   **Nombres/Estilos de Fotógrafos**: by Annie Leibovitz, from Magnum Photo, candid street photography.
*   **Atrezzo**: holding a coffee mug, wearing ancient jewelry, under a crystal chandelier.
*   **Manos**: Aunque la calidad de las manos ha mejorado notablemente con SDXL, aún puedes experimentar. Incluye palabras como manos detalladas o manos anatómicamente correctas en el prompt para guiar al modelo.

##### 3.4. Evitar Errores Comunes
*   **No ser Vago o Contradictorio**: Evita prompts que confundan al modelo, como pedir "Una foto detallada de un gato, estilo anime".
*   **No Mezclar Demasiados Estilos o Temas**: Combinar temas y estilos conflictivos puede resultar en una imagen inconexa o abarrotada.
  *   *Ejemplo a evitar*: "Un castillo medieval futurista con robots y caballeros, en un estilo manga fotorrealista.".
*   **No Referenciar Cosas Fuera de la Imagen**: No incluyas descripciones que no estén literalmente en la imagen generada, como "como si el camarógrafo estuviera tomando la foto desde lo alto de un rascacielos".
*   **No Usar Frases Redundantes de Enfoque**: Evita frases como "el enfoque principal es" o "se presta especial atención a...". La estructura del prompt y el orden en que se describen las cosas implican automáticamente en qué debe enfocarse la imagen.

#### 4. Prompts Negativos
Los prompts negativos son una herramienta esencial para refinar los resultados, indicando a la IA lo que **NO** quieres ver en la imagen generada. Actúan como un punto de anclaje de alta dimensión del que el proceso de generación se aleja. Su uso se ha vuelto esencial desde Stable Diffusion v2 y siguen siendo muy útiles en SDXL.
##### 4.1. Utilidad y Aplicación
*   **Eliminar Elementos No Deseados**: Son útiles para eliminar elementos no deseados. Por ejemplo, si quieres evitar personas en la imagen, agrega "sin personas" al prompt negativo.
  *   *Ejemplo*: Si tienes una imagen de una calle y quieres eliminar los coches, puedes usar "car" como prompt negativo.
*   **Modificar el Estilo**: Pueden influir en el estilo de una imagen. Para conseguir un estilo más fotorrealista, puedes usar prompts negativos como "painting" y "cartoon". Para dar nitidez a una imagen, puedes usar "blur".
*   **Mejorar la Estética General**: Añadir algunos prompts negativos puede mejorar significativamente la estética de las imágenes generadas. Palabras como "ugly" y "disformed" son ejemplos efectivos.

##### 4.2. Prompts Negativos Comunes y Universales
Aunque SDXL es más robusto y puede requerir menos prompts negativos para eliminar artefactos y errores de IA en comparación con SD 1.5 y 2.1, los siguientes son altamente recomendados:
*   **Frase Negativa Universal (para mejorar la calidad general)**: blur, ugly, tiling, bad art, poorly drawn hands, poorly drawn feet, poorly drawn face, out of frame, extra limbs, disfigured, deformed, body out of frame, bad anatomy, watermark, signature, cut off, low contrast, underexposed, overexposed, beginner, amateur, distorted face.
*   **Embeddings Negativos**: Se pueden usar para comunicar contexto negativo o restricciones al modelo sin tener que escribir prompts negativos largos. Por ejemplo, "sin deformaciones".

##### 4.3. Prompts Negativos para Usos Específicos
Al crear imágenes que reflejen un estilo o un entorno específicos, es útil añadir indicaciones negativas relacionadas con el tipo de imagen artística que se pretende producir.
*   **Para Fotos Fotorrealistas**: Ayudan a garantizar que las imágenes generadas parezcan naturales. unnatural, unrealistic, cartoon, illustration, painting, drawing, unreal engine, oversaturated, low saturation, surreal, underexposed, overexposed, jpeg artifacts, conjoined, aberrations, multiple levels, harsh lighting, anime, sketches, twisted, video game, photoshop, creative, UI, abstract, collapsed, rotten, extra windows.
  *   *Opcionales (dependiendo del resultado deseado)*: black and white, monochrome.
*   **Para Pinturas, Dibujos e Ilustraciones**:. bad art, photorealistic, realism, realistic, stock image, stock photo, bad fan art, lazy art, text, stacked background, noise, poor detailing.
*   **Para Paisajes**:. plain background, boring, plain, standard, homogenous, uncreative, unattractive, opaque, distorted details, details are low, grains, grainy, blurry, portrait, oversaturated, low contrast, underexposed, overexposed, lowres, low quality, close-up, macro, surreal, multiple views, multiple angles.
  *   *Opcionales (dependiendo del resultado deseado)*: grayscale, monochrome, foggy, dark.
*   **Para Paisajes Urbanos y Vistas de Calles**:. oversaturated, low contrast, underexposed, overexposed, lowres, low quality, solid background, plain background, asymmetrical buildings, jpeg artifacts, close-up, macro, surreal, multiple views, multiple angles, creepy, scary, blurry, grainy, unreal sky, weird colors, deformed structures.
  *   *Opcionales (dependiendo del resultado deseado)*: people, pets, cars, animals.
*   **Para Imágenes con Retratos de Personas y Animales**:. disfigured, disproportionate, bad anatomy, bad proportions, ugly, out of frame, mangled, asymmetric, cross-eyed, depressed, immature, stuffed animal, out of focus, high depth of field, cloned face, cloned head, age spot, skin blemishes, collapsed eyeshadow, asymmetric ears, imperfect eyes, unnatural, conjoined, missing limb, missing arm, missing leg, poorly drawn face, poorly drawn feet, poorly drawn hands, floating limb, disconnected limb, extra limb, malformed limbs, malformed hands, poorly rendered face, poor facial details, poorly rendered hands, double face, unbalanced body, unnatural body, lacking body, long body, cripple, old, fat, cartoon, 3D, weird colors, unnatural skin tone, unnatural skin, stiff face, fused hand, skewed eyes, surreal, cropped head, group of people.
  *   *Opcionales (dependiendo del resultado deseado)*: floating hair, childish, mustache, beard.

#### 5. Ajustes de Configuración del Modelo (Prompt Parameters)
Además del prompt en sí, los parámetros de configuración del modelo son cruciales para afinar el resultado de las imágenes generadas por SDXL.

##### 5.1. Parámetros Generales
*   **Scheduler (Planificador)**: Actúa como un director de orquesta que asegura que cada parte del modelo funcione correctamente, influyendo en la calidad y el estilo de la imagen generada.
  *   **Samplers (Muestreadores)**:
    *   `DPM++ 2M Karras`: **Excelente para fotorrealismo y detalle fino**. Un estándar de alta calidad.
    *   `Euler a`: **Bueno para estilos más pictóricos y artísticos**. Más rápido, ideal para iteraciones.
    *   `Restart`: **Puede mejorar la coherencia en imágenes complejas**. Usar con 1 o 2 reinicios.
*   **Steps (Pasos)**: Representa las iteraciones de refinamiento. Cuantos más pasos permitas, más se refinará y pulirá la imagen, aunque esto requerirá más tiempo y potencia computacional.
  *   **Rango ideal:** **25-40**.
  *   **Menos de 25:** Puede resultar en una imagen poco definida o "quemada".
  *   **Más de 40:** Rendimientos decrecientes. Generalmente no aporta más detalle y solo aumenta el tiempo de generación.
  *   **Recomendación inicial:** **30**.
  *   *Un valor común en ejemplos es*: **50 Steps**.
*   **Guidance Scale (CFG Scale)**: Es como establecer la estrictez de las direcciones. Un valor más alto asegura que la IA se adhiera más al prompt, mientras que un valor más bajo le da más libertad para interpretar y añadir su propio toque.
  *   **Rango ideal:** **5-8**.
  *   **Menos de 5:** El modelo se vuelve muy "creativo" y puede desviarse del prompt.
  *   **Más de 8:** El modelo se adhiere muy estrictamente al prompt, pudiendo perder naturalidad y generar artefactos.
  *   **Recomendación inicial:** **7**.
  *   *Un valor común en ejemplos es*: **7**.
  *   Para retratos en primer plano con el modelo Realistic Stock Photo: Se recomienda **reducir la CFG scale a 3**.
*   **Seed (Semilla)**: Es tu ancla de consistencia. Al usar la misma semilla, el modelo producirá el mismo resultado cada vez, dadas las mismas entradas y parámetros. Para fijar la semilla, se debe desmarcar la opción de semilla aleatoria.
*   **Styles (Estilos)**: SDXL ofrece una rica paleta de **más de 90 estilos** (fotografía, dibujo animado, line art, low poly, etc.) que pueden dictar el lenguaje visual de tu salida y transformar el mismo prompt en experiencias visuales muy diferentes.
  *   **SAI (Stability AI) Styles**: Son **presets que se pueden añadir al prompt para guiar el estilo general**.
    *   **Ejemplos:** `SAI-Anime`, `SAI-Photographic`, `SAI-Cinematic`, `SAI-Fantasy`.
    *   Se deben usar en el prompt positivo.

##### 5.2. Parámetros Adicionales y Tweaks
*   **Resolución:**
  *   **Nativa:** **1024x1024**.
  *   **Aspect Ratios Comunes:** **1:1 (1024x1024), 16:9 (1344x768), 4:3 (1152x896), 3:2 (1216x832)**.
  *   **Evitar resoluciones muy alejadas de la nativa para prevenir duplicación de sujetos o deformidades**.
*   **Refiner (Refinador):**
  *   SDXL tiene un **modelo de refinamiento opcional para añadir detalles finos al final del proceso**.
  *   **Uso:** **Aplicar el refinador en los últimos 20-30% de los pasos** (ej. `refiner_switch_at = 0.75`).
  *   **No siempre es necesario**, especialmente si se usan buenos LoRAs.
*   **LoRAs (Low-Rank Adaptation):**
  *   SDXL tiene un **ecosistema masivo de LoRAs para añadir estilos, personajes o conceptos específicos**.
  *   **Uso:** Se activan con un trigger keyword y se ajusta su peso (ej. `< *lora:mi_estilo:0.8* >`).
*   **CLIP Skip:**
  *   **Omitir las últimas capas del modelo CLIP puede a veces mejorar la composición o la estética**.
  *   **Valor recomendado (si se usa):** **2**.
*   **ADM (AdaLN-Zero Module) Guidance:**
  *   **Controla la adherencia a la estética en las primeras etapas**.
  *   **Uso avanzado:** Se puede ajustar el `adm_guidance_end_step` (ej. `0.3`) para que solo afecte al principio de la generación.

##### 5.3. Modelos Fotorrealistas Específicos para SDXL
SDXL tiene la capacidad de usar modelos entrenados o "checkpoints" que cambian la forma en que genera imágenes para mejorar el fotorrealismo.
*   **RealVisXL**: Este modelo es una fusión de varios otros modelos fotorrealistas de SDXL, ofreciendo excelentes resultados y generando rostros menos "perfectos".
  *   **Negative Prompt recomendado**: (worst quality, low quality, illustration, 3d, 2d, painting, cartoons, sketch), open mouth.
  *   **Sampler recomendado**: *Karras DPM++ SDE* con **30 steps**.
*   **Realistic Stock Photo**: Este checkpoint combina otros modelos con entrenamiento específico de fotos de bancos de imágenes. Es eficaz, especialmente para retratos en primer plano de personas "normales".
  *   **Recomendación**: Reducir la **CFG scale a 3** para primeros planos.
*   **Copax TimeLessXL**: Un modelo muy completo, entrenado para generar no solo imágenes realistas, sino también en una gran variedad de estilos y géneros.
  *   **Negative Prompt recomendado**: (worst quality, low quality, illustration, 3d, 2d), open mouth, tooth,ugly face, old face, long neck,.
*   **Realities Edge XL**: Promete el mejor fotorrealismo de SDXL, mejorando la falta de detalle y textura del modelo base y corrigiendo defectos anatómicos.
  *   **Sampler recomendado**: *DPM+ 3M SDE Karras*.

#### 6. Comparativa SDXL 1.0 vs. Stable Diffusion 1.5 (Contexto)
Entender las diferencias entre SDXL 1.0 y su predecesor, Stable Diffusion 1.5, es crucial para apreciar las capacidades de SDXL y justificar las mejores prácticas de prompt engineering.
*   **Calidad de Imagen**: **SDXL 1.0 ofrece una calidad de imagen significativamente superior** de forma predeterminada. Las imágenes generadas con SDXL exhiben mayor detalle, mejor composición y una interpretación más precisa de los prompts de texto.
*   **Parámetros del Modelo**: SDXL cuenta con **2.6 mil millones de parámetros**, más de tres veces los 860 millones de Stable Diffusion 1.5. Esta diferencia sustancial permite a SDXL capturar relaciones más complejas y generar mayor precisión y detalle. SDXL utiliza **dos codificadores de texto** (OpenCLIP VIT/G con 695 millones de parámetros y CLIP VIT/L con 123 millones de parámetros), mientras que SD 1.5 usa uno (CLIP VIT-L/14 con 123 millones de parámetros).
*   **Requisitos de Hardware (VRAM)**: SDXL requiere una tarjeta gráfica con al menos **8 GB de VRAM**, el doble que los 4 GB mínimos de Stable Diffusion 1.5.
*   **Velocidad de Generación**: Stable Diffusion 1.5 es más rápido para crear imágenes en general. Sin embargo, **SDXL tiene una ventaja en el tiempo de generación para imágenes de alta resolución**.
*   **Madurez del Ecosistema**: Stable Diffusion 1.5 tiene un ecosistema más maduro con una amplia gama de checkpoints afinados por la comunidad. SDXL aún carece de esta variedad en su base, aunque está en evolución.
*   **Estilo Base**: La base de SDXL carece de un estilo propio definido, lo que hace que sea más importante para los usuarios especificar el estilo deseado directamente en el prompt.

#### 7. Recomendaciones para el Agente de IA
Para que el agente de IA pueda optimizar los prompts del usuario y sugerir configuraciones del modelo:
1.  **Analizar el Prompt Original del Usuario**: Identificar el tema principal, el estilo deseado (si se menciona o infiere), los elementos clave y cualquier posible ambigüedad, contradicción o falta de detalle.
2.  **Aplicar la Anatomía del Prompt de SDXL**: Reestructurar el prompt del usuario siguiendo la secuencia **Tema, Imagen detallada, Descripción del entorno, Estado de ánimo/Atmósfera, Estilo y Ejecución del estilo**. Añadir detalles progresivos, específicos y objetivos, y establecer relaciones espaciales claras entre los elementos.
3.  **Incorporar Palabras Clave de Calidad y Estilo**:
  *   Si el usuario busca imágenes de alta calidad, sugerir incluir términos como obra maestra, máxima calidad, detalles extremos.
  *   Si el objetivo es fotorrealismo, añadir foto o fotografía al principio del prompt y utilizar términos específicos de **iluminación, tipo de cámara, película fotográfica, distancia focal, encuadre, y detalles de piel**.
  *   Para cualquier estilo, utilizar **descriptores específicos** para el estilo y el contenido.
4.  **Sugerir Ponderación (Weight Syntax)**: Identificar los elementos más importantes en el prompt del usuario y sugerir la aplicación de la sintaxis de peso (palabra:1.x) para hacerlos más prominentes.
5.  **Generar Prompts Negativos Contextuales**:
  *   Aplicar la **Frase Negativa Universal** por defecto para mejorar la calidad general de la imagen.
  *   Analizar el estilo deseado y el contenido del prompt del usuario para incorporar **prompts negativos específicos** de las listas proporcionadas (ej. para fotorrealismo, paisajes, retratos), que eviten elementos no deseados o estilos contradictorios.
  *   Si el prompt es para fotorrealismo, asegurarse de incluir prompts negativos que eliminen explícitamente elementos no realistas como cartoon, illustration, painting, unreal engine.
6.  **Sugerir Ajustes de Configuración del Modelo**:
  *   Proponer los valores recomendados y rangos ideales para **Steps** (ej. inicial 30, ideal 25-40) y **Guidance Scale (CFG)** (ej. inicial 7, ideal 5-8).
  *   Sugerir los **Samplers** más adecuados según el objetivo (ej. `DPM++ 2M Karras` para fotorrealismo, `Euler a` para estilos artísticos).
  *   Proponer la **Resolución Nativa (1024x1024)** y **Aspect Ratios Comunes**.
  *   Sugerir el uso del **Refinador** y su porcentaje de aplicación si es necesario.
  *   Recomendar la consideración de **LoRAs** para estilos o conceptos específicos.
  *   Indicar el uso de **SAI Styles** para guiar el estilo general.
  *   Si el objetivo es fotorrealismo, sugerir modelos específicos como **RealVisXL**, **Realistic Stock Photo**, **Copax TimeLessXL** o **Realities Edge XL**, e indicar sus configuraciones recomendadas de sampler, steps y negative prompt si aplican.
  *   Recordar la importancia de **fijar la Seed** para reproducibilidad, desmarcando la opción de semilla aleatoria.
  *   Advertir sobre el requisito mínimo de **8 GB de VRAM** para SDXL.
  *   Considerar el ajuste de **CLIP Skip** (valor 2) y **ADM Guidance** para un control avanzado.
7.  **Revisión y Refactorización**: El agente debe asegurar que el prompt optimizado sea conciso pero descriptivo, evite la ambigüedad, no sea repetitivo y no haga referencia a elementos externos a la imagen generada.
8.  **Formato de Salida**: Presentar el prompt optimizado y las sugerencias de configuración de manera clara y estructurada en formato markdown.