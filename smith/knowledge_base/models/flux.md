Aquí tienes una base de conocimientos en formato Markdown, diseñada para que un agente de inteligencia artificial optimice prompts y sugiera ajustes de configuración para los modelos FLUX:

```markdown
# Base de Conocimiento para Optimización de Prompts en Modelos FLUX

## 1. Filosofía del Modelo FLUX

FLUX está diseñado para entender el **lenguaje natural y descriptivo**, a diferencia de otros modelos que dependen de "etiquetas de calidad". La filosofía central es que el prompt debe escribirse como si se le estuviera **describiendo una escena a un artista humano**. Sus puntos más fuertes son la **coherencia conceptual y la adherencia al prompt**.

FLUX utiliza un enfoque novedoso llamado **“flow matching”**, que es un avance sobre los modelos tradicionales basados en difusión, lo que le permite crear imágenes con detalle, precisión y una interpretación creativa excepcionales. Está construido sobre una arquitectura híbrida de bloques de transformadores de difusión multimodal y paralela, escalada a 12 mil millones de parámetros.

## 2. Parámetros Clave y Ajustes de Configuración

### 2.1. CFG Scale (Guía de Clasificador Libre)

*   **Rango ideal:** **3-6**.
*   **Menos de 3:** Resulta en demasiada libertad creativa y puede desviarse del prompt.
*   **Más de 6:** El modelo se vuelve muy rígido. A diferencia de SDXL, valores altos no necesariamente mejoran la calidad y pueden limitar la creatividad.
*   **Recomendación inicial:** **4.5**.

### 2.2. Variantes del Modelo FLUX

FLUX.1 está disponible en varias variantes, cada una optimizada para diferentes propósitos:

*   **FLUX.1 Pro:** Es el modelo insignia de mayor calidad, ideal para la generación final y uso profesional. Sobresale en seguimiento del prompt, calidad visual, detalle de imagen y diversidad de salida. Generalmente, solo está disponible vía API.
*   **FLUX.1 Pro 1.1 y Ultra:** La versión Pro 1.1 supera al Pro original, siendo más económica y de mejor rendimiento. Las variantes Ultra ofrecen salidas de ultra alta resolución (hasta 4 megapíxeles), con Ultra Raw capturando una estética más natural.
*   **FLUX.1 Dev:** Un modelo open-weight, "guidance-distilled" diseñado para aplicaciones no comerciales. Ofrece calidad y adherencia al prompt similares a la versión Pro, pero con mayor eficiencia, lo que permite su ejecución en hardware de consumo. Requiere más de 12GB de VRAM.
*   **FLUX.1 Schnell:** Es la versión más rápida, ideal para iteraciones rápidas y prototipado. Puede ser ligeramente menos detallada que la versión Pro. Es el equivalente a un modelo SDXL Lightning, priorizando la velocidad de generación con menos pasos, aunque con una ligera pérdida de fidelidad de imagen. Puede ejecutarse en sistemas con 12GB de VRAM.

### 2.3. Consideraciones de Hardware para el Rendimiento Óptimo

Para optimizar el rendimiento con los modelos FLUX, que son considerablemente grandes:

*   **Almacenamiento:** Los datos deben almacenarse en el **almacenamiento más rápido posible**. Las unidades NVMe PCIe Gen5 (como las Crucial T700s) son muy recomendables, ya que pueden cargar 40-50 GB de datos en segundos y son la forma más rentable de mejorar el rendimiento. También pueden actuar como memoria virtual.
*   **Memoria RAM del Sistema:** Es **super importante** debido al tamaño de los modelos FLUX, que a menudo no caben completamente en la VRAM de la GPU.
    *   Considera la posibilidad de **actualizar a 96 GB, 128 GB o 192 GB** si tu sistema lo permite.
    *   Más RAM ayuda a **absorber todos los datos** y reduce la dependencia de la memoria virtual, que es más lenta y puede introducir latencia.
    *   Permite una mayor capacidad de multitarea.
*   **GPU (Tarjeta Gráfica):** Las GPUs de consumo estándar no pueden manejar todos los modelos FLUX completamente en su propia memoria.
    *   **GPUs Profesionales:** Modelos como la **RTX 5880 Ada Generation** o la **RTX 6000 Ada Generation** ofrecen 48 GB de VRAM, lo que proporciona un rendimiento y estabilidad excepcionales, aunque son muy costosas.
    *   **GPUs de Consumo (Recomendadas):**
        *   **RTX 4090:** Es la más potente con 24 GB de VRAM, pero su rendimiento está limitado en comparación con las GPUs profesionales debido a la menor cantidad de RAM.
        *   **RTX 4080 Super:** Ofrece 16 GB de VRAM con un bus de 256 bits. Las variantes "Super" son más nuevas y potentes.
        *   **RTX 4070 series (4070, 4070 Ti, 4070 Ti Super):** Tienen un bus de 256 bits, lo que las hace adecuadas, incluso las versiones con 12 GB de VRAM, especialmente si se combina con una RAM de sistema y un almacenamiento rápidos.
        *   **RTX 4060 Ti 16 GB:** Aunque tiene 16 GB de VRAM, su bus de memoria de 128 bits es menos ideal para FLUX, lo que puede resultar en un rendimiento ligeramente más lento en comparación con otras opciones.
    *   **GPUs Externas (eGPU):** Permiten conectar una GPU potente de escritorio a una laptop a través de Thunderbolt 3/4/5 para mejorar significativamente el rendimiento.
*   **Modelos Cuantizados (GGUF-Q8):** Para la generación local, los modelos GGUF-Q8 son preferibles, ya que producen salidas de imagen casi idénticas a los modelos FP16 originales, pero requieren casi la mitad de VRAM y son más rápidos.

## 3. Mejores Prácticas de Prompting para FLUX

Para obtener los mejores resultados, considera estos consejos al construir tus prompts:

### 3.1. Lenguaje Natural y Detalle

*   Escribe tus prompts en **lenguaje natural**, como si le estuvieras explicando la escena a un ser humano. Utiliza oraciones completas en lugar de solo palabras clave.
*   Sé **extremadamente específico y detallado**. En lugar de "un coche", describe "un coche deportivo rojo de los años 80, aparcado en una calle mojada por la lluvia y reflejando las luces de neón de la ciudad". Cuanto más detalle proporciones, mejor interpretará FLUX tu visión.

### 3.2. Estructura del Prompt

Un prompt bien elaborado para FLUX.1 típicamente incluye los siguientes componentes:

*   **Sujeto:** El foco principal de la imagen.
*   **Estilo:** El enfoque artístico o la estética visual.
*   **Composición:** Cómo se organizan los elementos dentro del encuadre.
*   **Iluminación:** El tipo y la calidad de la luz en la escena.
*   **Paleta de Colores:** Los colores dominantes o el esquema de color.
*   **Humor/Atmósfera:** El tono emocional o el ambiente de la imagen.
*   **Detalles Técnicos:** Ajustes de cámara, perspectiva o técnicas visuales específicas.
*   **Elementos Adicionales:** Detalles de apoyo o información de fondo.

### 3.3. Técnicas de Prompting Avanzadas

*   **Composición por Capas (Layered Prompts):** Para escenas complejas, estructura tu prompt describiendo la escena en capas: **primero el fondo, luego el plano medio y finalmente el primer plano**. Sé claro y jerárquico en la descripción de cada capa.
*   **Integración del Estilo:** En lugar de simplemente añadir una etiqueta (`oil painting`), integra el estilo en la descripción, por ejemplo: "una pintura al óleo con pinceladas visibles y texturizadas". Puedes referenciar artistas o movimientos artísticos específicos para guiar la salida de FLUX. También puedes fusionar múltiples estilos artísticos.
*   **Renderizado de Texto:** FLUX es **excepcionalmente bueno renderizando texto** dentro de las imágenes. Puedes incluir texto directamente en el prompt (ej., `"...un cartel de neón en la pared que dice 'BIENVENIDO AL FUTURO'"`). Asegúrate de describir la **fuente, estilo, tamaño, color y ubicación del texto**, y experimenta con efectos como distorsión o brillo.
*   **Detalles Técnicos:** Incluye ajustes de cámara, tipo de lente, apertura, ángulos y otros aspectos técnicos para influir significativamente en la imagen final.
*   **Combinación de Conceptos:** FLUX sobresale en la capacidad de combinar ideas o temas dispares para crear imágenes únicas (ej., "La Última Cena" reimaginada con robots en un entorno futurista).
*   **Contraste y Yuxtaposición:** Crea contrastes visuales dentro del prompt para obtener imágenes impactantes (ej., naturaleza vibrante versus decaimiento urbano). Describe cómo deben transicionar los conceptos, si de forma abrupta o gradual.
*   **Humor y Atmósfera:** Describe el tono emocional o el ambiente deseado para ayudar a FLUX a generar imágenes con la sensación adecuada (ej., "una acogedora cafetería-librería cálidamente iluminada en una noche lluviosa").
*   **Perspectivas Inusuales:** Experimenta con puntos de vista únicos, como una "vista a nivel de insecto", para crear imágenes visualmente interesantes.
*   **Materiales Transparentes:** FLUX.1, especialmente la variante `[dev]`, ha mejorado la capacidad de renderizar objetos a través de materiales transparentes. Para lograrlo, **declara explícitamente** qué objeto debe estar delante y cuál detrás, o qué se ve a través del material transparente (ej., "un hermoso paisaje visible a través de una ventana de cristal").
*   **Narrativas Temporales:** Desafía a FLUX a transmitir una sensación de tiempo que pasa o una historia que se desarrolla dentro de una sola imagen (ej., el ciclo de vida de una mariposa en secciones que se mezclan).
*   **Gradientes Emocionales:** Dirige a FLUX para crear imágenes que transmitan una progresión de emociones o estados de ánimo a lo largo de la escena (ej., un viaje de la desesperación a la esperanza en un paisaje cambiante).
*   **Equilibrio entre Detalle y Libertad:** Si bien los detalles específicos guían a FLUX, dejar algunos aspectos abiertos a la interpretación puede conducir a resultados sorprendentes y creativos.
*   **Uso de Herramientas de Apoyo:** Utiliza recursos como el **Free Flux AI Prompt Generator** para simplificar la formulación de prompts y la **Flux Prompts Gallery** para encontrar inspiración y aprender de ejemplos exitosos.

## 4. Errores Comunes a Evitar

Para obtener los mejores resultados, es crucial evitar estas prácticas:

*   **Evitar el "Tag-Stuffing":** No satures el prompt con etiquetas genéricas como `masterpiece, 8k, ultra detailed`. Esto no funciona bien con FLUX y puede degradar la calidad, ya que el modelo se basa en descripciones detalladas en lenguaje natural.
*   **Uso del Prompt Negativo:** Es menos necesario que en otros modelos. Úsalo solo para eliminar elementos muy específicos que puedan aparecer. FLUX generalmente entiende bien las exclusiones si se formulan en el prompt principal (ej., `"una habitación limpia y ordenada, sin nada fuera de lugar"`).
*   **Sintaxis Incorrecta y Pesos de Prompt:** Las variantes `[dev]` y `[schnell]` de FLUX.1 **no soportan pesos de prompt** (la sintaxis `(palabra:1.3)` que se usa en otros modelos). En su lugar, utiliza frases como "con énfasis en" o "con un enfoque en" para guiar la atención del modelo.
*   **"White background" en [dev]:** Esta frase puede causar salidas borrosas en la variante `[dev]`. Es mejor evitarla en el prompt para este modelo específico.
*   **Prompting Caótico:** No amontones palabras clave sin un orden lógico. Piensa en cómo le describirías algo a un artista humano; la descripción debe ser **lógica y autoexplicativa**. Para prompts complejos, es útil desglosarlos en **fragmentos más pequeños o frases más cortas** que se centren en un solo elemento a la vez (sujeto, texto, tono, estilo, etc.).
*   **Sobrecargar el Prompt:** Demasiadas ideas conflictivas pueden generar salidas confusas o incoherentes.
*   **Descuidar la Composición:** No te olvides de guiar la composición general de la imagen, no solo los elementos individuales.
*   **Ignorar la Iluminación y la Atmósfera:** Estos elementos son fundamentales y pueden influir en gran medida en el estado de ánimo y el realismo de la imagen generada.
*   **Ser Demasiado Vago:** Los prompts extremadamente generales pueden llevar a resultados genéricos o impredecibles.
*   **Olvidar el Estilo:** A menos que se especifique, FLUX podría por defecto generar una imagen en un estilo realista. Siempre indica si deseas un enfoque artístico particular.

## 5. Entrenamiento con FLUX (LoRA)

Si se entrena con modelos FLUX para LoRA (Low-Rank Adaptation), considera lo siguiente:

*   El **lenguaje natural en las descripciones** es más efectivo que el captioning con comas o tags Danbooru.
*   El **entrenamiento sin captions** puede producir resultados flexibles y de buena calidad.
*   Datasets más pequeños (20-30 imágenes) a menudo son más flexibles que los grandes.
*   Una **resolución de 512** para el entrenamiento produce excelentes resultados, superando y siendo más rápida que 1024x.
*   Para una **captura de parecido fenomenal**, se pueden usar 20-40 imágenes y alrededor de 1500 pasos.
*   Para entrenar una LoRA con el modelo Flux Dev, se necesita una GPU NVIDIA RTX 3000 o 4000 Series con **al menos 24 GB de VRAM**.
*   El finetuning completo BF16 se puede lograr también con 24GB de VRAM.
```