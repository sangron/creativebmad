# Prompting Guide - Image-to-Image

> Prompt de 512 tokens máximo

**FLUX.1 Kontext** facilita la edición de imágenes. Especifica lo que quieres cambiar y el modelo lo seguirá. Es capaz de entender el contexto de la imagen, lo que facilita su edición sin tener que describir en detalle lo que quieres hacer.

## Modificaciones Básicas de Objetos

**FLUX.1 Kontext** es muy bueno para la modificación directa de objetos. Por ejemplo, si queremos cambiar el color de un objeto, podemos indicarlo con un prompt.

![Input image of a yellow car](imgs/3ae6ee032b85373b84934574f3ac3bb2fb792d64-2048x1365.jpg)
*   **Imagen de entrada:** Coche amarillo.

![Output image: Yellow car changed to red](imgs/b404ea99e309e5b4bab6fcd82a4a13ad18f2c04b-1248x832.jpg)
*   **Imagen de salida:** Coche amarillo cambiado a rojo.

## Precisión del Prompt: De Básico a Completo

Como regla general, ser más explícito nunca está de más si el número de instrucciones por edición no es demasiado complicado.

Si quieres editar la imagen con más modificaciones, es útil ser más explícito en tus prompts para asegurarte de obtener el resultado deseado.

### Ediciones Rápidas

Aunque el uso de prompts muy simples puede dar buenos resultados, también puede cambiar el estilo de la imagen de entrada.

**Prompt:** *"Cambiar a diurno"*

![Input image: Painting of a nighttime street scene](imgs/2667b6eeae409799486cda0bddeb8e8ae52dfe0a-843x461.jpg)
*   **Imagen de entrada:** Pintura de una escena callejera nocturna.

![Output 1: Street scene changed to daytime, style altered](imgs/7ffae31e7de2e608f497615a097ae03797c812e8-1392x752.jpg)
*   **Salida 1:** Escena callejera cambiada a diurno, estilo alterado.

![Output 2: Street scene changed to daytime, different style alteration](imgs/fd05b76128248932ccc91a5c6d603a791d141a1b-1392x752.jpg)
*   **Salida 2:** Escena callejera cambiada a diurno, alteración de estilo diferente.

### Ediciones Controladas

Si añadimos más instrucciones a nuestro prompt, podemos obtener resultados muy similares a la imagen de entrada.

**Prompt:** *"Cambiar a diurno manteniendo el mismo estilo de la pintura"*

![Input image: Painting of a nighttime street scene](imgs/2667b6eeae409799486cda0bddeb8e8ae52dfe0a-843x461.jpg)
*   **Imagen de entrada:** Pintura de una escena callejera nocturna.

![Output image: Street scene changed to daytime, original painting style maintained](imgs/5e7e898a49db5c24cd6816281bee1bc8fa065a8a-1392x752.jpg)
*   **Imagen de salida:** Escena callejera cambiada a diurno, estilo de pintura original mantenido.

### Transformaciones Complejas

Si quieres cambiar varias cosas en la imagen de entrada, generalmente es bueno añadir tantos detalles como sea posible, siempre y cuando las instrucciones por edición no sean demasiado complicadas.

**Prompt:** *"change the setting to a day time, add a lot of people walking the sidewalk while maintaining the same style of the painting"*

![Input image: Painting of an empty nighttime street, same as quick_edit_input.jpg](imgs/2667b6eeae409799486cda0bddeb8e8ae52dfe0a-843x461.jpg)
*   **Imagen de entrada:** Pintura de una calle nocturna vacía.

![Output image: Street scene changed to daytime with people, original painting style maintained](imgs/55d599134f882ce29b47e78be2e13d909688aa57-1392x752.jpg)
*   **Imagen de salida:** Escena callejera cambiada a diurno con gente, estilo de pintura original mantenido.

## Transferencia de Estilo

### Usando Prompts

Al trabajar en prompts de transferencia de estilo, sigue estos principios:

1.  **Nombra el estilo específico**: En lugar de términos vagos como "hazlo artístico", especifica exactamente lo que deseas ("Transformar a estilo artístico Bauhaus", "Convertir a pintura de acuarela")
2.  **Referencia a artistas o movimientos conocidos**: Para resultados más precisos, incluye referencias de estilo reconocibles ("estilo de pintura renacentista", "como un póster de arte pop de los años 60")
3.  **Detalla las características clave**: Si nombrar el estilo no funciona, podría ser bueno describir los elementos visuales que definen el estilo:
    *   "*Transformar a pintura al óleo con pinceladas visibles, textura de pintura gruesa y rica profundidad de color*"
4.  **Preserva lo que importa**: Indica explícitamente qué elementos no deben cambiar:
    *   "Cambiar a estilo artístico Bauhaus manteniendo la composición y el posicionamiento original del objeto"

![Input image: Symmetrical architectural photo](imgs/cea7c2566880221759691bcd3fe32032a6517722-1408x792.jpg)
*   **Imagen de entrada:** Foto arquitectónica simétrica.

![Output image: Architectural photo converted to pencil sketch](imgs/b3c1a2881d29f1a24a7dac87a29ea5e1e239215d-1392x752.jpg)
*   **Imagen de salida:** Foto arquitectónica convertida en boceto a lápiz.

![Output image: Architectural photo transformed into an oil painting](imgs/dd190a7f7c52fd80b1e6735dce7e3840f9b0d69a-1392x752.jpg)
*   **Imagen de salida:** Foto arquitectónica transformada en una pintura al óleo.

### Usando Imagen de Entrada

También puedes usar imágenes de entrada como referencias de estilo para generar nuevas imágenes. Por ejemplo, con el prompt: *"Usando este estilo, un conejito, un perro y un gato están tomando el té sentados alrededor de una pequeña mesa blanca"* obtenemos:

![Input image for style reference 1: Stylized image](imgs/17f65f8e195e01672bbb1fc0876c5dfd8ba2cab5-1686x1166.jpg)
*   **Imagen de entrada para referencia de estilo 1:** Imagen estilizada.

![Output image using style from reference 1: Tea party](imgs/62eb25aa8f24d0f0b7524d052b096c93e4fa6dcc-1248x832.jpg)
*   **Imagen de salida usando el estilo de la referencia 1:** Fiesta del té.

![Input image for style reference 2: Different stylized image](imgs/4f8dfc5abd8dcd90ab6684639851fc51636cb5d2-1610x2052.jpg)
*   **Imagen de entrada para referencia de estilo 2:** Imagen estilizada diferente.

![Output image using style from reference 2: Tea party](imgs/9543fd35e3e04680b564dd57715649b2132d0fd8-880x1184.jpg)
*   **Imagen de salida usando el estilo de la referencia 2:** Fiesta del té.

![Input image for style reference 3: Yet another stylized image](imgs/a18b44009c5cbd4a0d876ea4b4fde372e2d92cb6-843x1118.jpg)
*   **Imagen de entrada para referencia de estilo 3:** Otra imagen estilizada.

![Output image using style from reference 3: Tea party](imgs/16d6244b1288a42539f089ae2ecea46e5da0315a-880x1184.jpg)
*   **Imagen de salida usando el estilo de la referencia 3:** Fiesta del té.

### Transformar imágenes en diferentes estilos

**FLUX.1 Kontext** te permite transformar imágenes de formas creativas. En el ejemplo siguiente, reestilizamos nuestra foto en diferentes estilos visuales y también realizando diferentes actividades.

Si tu objetivo es cambiar drásticamente la imagen de entrada, generalmente es una buena idea hacerlo paso a paso como en la secuencia siguiente.

![Input image: Photo of a person](imgs/1d29f5eca1a66a660240aa86743bb78d2cf26f5a-422x750.jpg)
*   **Imagen de entrada:** Foto de una persona.

![Output image: Person restyled into Claymation style](imgs/1ae2ab452260efa05467c7c8ff355370f8d8712f-752x1392.jpg)
*   **Imagen de salida:** Persona reestilizada al estilo Claymation.

![Output image: Claymation character picking up weeds in a garden](imgs/a96c5a2ad71f7b38a1d3cb3e279e9deb8278d00b-752x1392.jpg)
*   **Imagen de salida:** Personaje de Claymation recogiendo malas hierbas en un jardín.

## Edición Iterativa con Prompts manteniendo la Consistencia del Personaje

**FLUX.1 Kontext** destaca en la consistencia del personaje, incluso después de múltiples ediciones. Partiendo de una imagen de referencia, podemos ver que el personaje es consistente a lo largo de la secuencia. Los prompts utilizados para cada edición se muestran en los subtítulos debajo de cada imagen.

![Input image: Woman](imgs/41fcbaa8d77c2c2d5bb49467ae6b5a89572022fa-1125x750.jpg)
*   **Imagen de entrada:** Mujer.

![Output image: Woman taking a selfie in Freiburg](imgs/800f6631c695ff5be4b82ef9cae0981073a0fecd-1248x832.jpg)
*   **Imagen de salida:** Mujer tomándose una selfie en Friburgo.

![Output image: Item removed from woman's face](imgs/2090d7d3b1ee0fb83cef25fb94b179163208417b-1248x832.jpg)
*   **Imagen de salida:** Objeto retirado de la cara de la mujer.

![Output image: Scene with woman now covered in snow](imgs/cc78fef1c0785656280a120647fb313fda6b977a-1248x832.jpg)
*   **Imagen de salida:** Escena con la mujer ahora cubierta de nieve.

Para la consistencia del personaje, puedes seguir este marco para mantener el mismo personaje en las ediciones:

1.  **Establece la referencia**: Comienza identificando claramente a tu personaje
    *   "Esta persona..." o "La mujer con el pelo corto y negro..."
2.  **Especifica la transformación**: Indica claramente qué aspectos están cambiando
    *   Entorno: "...ahora en un entorno de playa tropical"
    *   Actividad: "...ahora recogiendo malas hierbas en un jardín"
    *   Estilo: "Transformar a estilo Claymation manteniendo la misma persona"
3.  **Preserva los marcadores de identidad**: Menciona explícitamente lo que debe permanecer consistente
    *   "...mientras mantiene los mismos rasgos faciales, peinado y expresión"
    *   "...manteniendo la misma identidad y personalidad"
    *   "...preservando su apariencia distintiva"

**Error común**: Usar referencias vagas como "ella" en lugar de "La mujer con el pelo corto y negro"

## Edición de Texto

**FLUX.1 Kontext** puede editar directamente el texto que aparece en las imágenes, facilitando la actualización de letreros, carteles, etiquetas y más sin recrear toda la imagen.

La forma más efectiva de editar texto es usando comillas alrededor del texto específico que deseas cambiar:

**Estructura del Prompt**: `Reemplazar '[texto original]' con '[texto nuevo]'`

**Ejemplo -** Podemos ver a continuación donde tenemos una imagen de entrada con "Choose joy" escrito, y reemplazamos "joy" con "BFL" - nótese el formato en mayúsculas para BFL.

![Input image: Sign saying 'Choose joy'](imgs/1bcbfec679e9456a7ad24c341a987ff90baa29b4-1024x768.jpg)
*   **Imagen de entrada:** Letrero que dice 'Choose joy'.

![Output image: Sign changed to 'Choose BFL'](imgs/6cc8691da257f2ee6b7b39c5dcf16985d05e6c08-1184x880.jpg)
*   **Imagen de salida:** Letrero cambiado a 'Choose BFL'.

![Input image:](imgs/d6dd70efc9b8135bbf67404ddfc48355d29f81fb-768x1280.jpg)
*   **Imagen de entrada:** [Imagen de un letrero con "Sync & Bloom"].

![Output image: Text replaced with 'FLUX & JOY'](imgs/4d00e8fc95fa43507e633dd46e692d090c8dcf36-800x1328.jpg)
*   **Imagen de salida:** Texto reemplazado con 'FLUX & JOY'.

![Input image: Montreal Winter Sports ](imgs/bb5f1bcc815fdfa574059952044734e0a9b928d4-3824x5032.jpg)
*   **Imagen de entrada:** Montreal Winter Sports.

![Output image: Montreal replaced to 'FLUX'](imgs/75e9da111513f78ecfdc96bbbe18e635dd575036-880x1184.jpg)
*   **Imagen de salida:** Montreal reemplazado por 'FLUX'.

### Mejores Prácticas para la Edición de Texto

*   **Usa fuentes claras y legibles** cuando sea posible. Las fuentes complejas o estilizadas pueden ser más difíciles de editar
*   **Especifica la preservación** cuando sea necesario. Por ejemplo: *"Reemplazar 'joy' con 'BFL' manteniendo el mismo estilo de fuente y color"*
*   **Mantén la longitud del texto similar** - Un texto drásticamente más largo o más corto puede afectar el diseño

## Pistas Visuales

También es posible usar Pistas Visuales para sugerir al modelo dónde realizar las ediciones.
Esto puede ser particularmente útil cuando deseas realizar cambios específicos en áreas concretas de una imagen.
Al proporcionar marcadores visuales o puntos de referencia, puedes guiar al modelo para que se centre en regiones particulares.

**Ejemplo:**: *"Añadir sombreros en las cajas"*

![Input image:](imgs/f9465832fe6316eeeb26ba0e1e01af3bcd0e35a2-1000x1500.jpg)
*   **Imagen de entrada:** [Imagen de cajas].

![Output image: Add hats in the boxes ](imgs/05b55d599423113a716e77a5972a4d441b6b0122-832x1248.jpg)
*   **Imagen de salida:** Añadir sombreros en las cajas.

## Cuando los Resultados no Coinciden con las Expectativas

### Consejo General de Solución de Problemas

Si el modelo está cambiando elementos que deseas mantener inalterados, sé explícito sobre la preservación en tu prompt. Por ejemplo: *"todo lo demás debe permanecer en blanco y negro"* o *"mantener todos los demás aspectos de la imagen original"*.

### La identidad del personaje cambia demasiado

Al transformar a una persona (cambiar su ropa, estilo o contexto), es fácil perder sus características de identidad únicas si los prompts no son lo suficientemente específicos.

*   Intenta ser más específico sobre los marcadores de identidad ("mantener exactamente la misma cara, peinado y características distintivas")
*   **Ejemplo**: *"Transformar al hombre en un guerrero vikingo mientras preserva sus rasgos faciales exactos, color de ojos y expresión facial"*

![Input image: Man](imgs/9582b50079c9c2965f12e7581d029f25d216fe73-2048x3072.jpg)
*   **Imagen de entrada:** Hombre.

![Output image (vague prompt): Man transformed into a Viking, identity changed](imgs/a52489e750a141ed18089b714ed407f70c3ce3e4-832x1248.jpg)
*   **Imagen de salida (prompt vago):** Hombre transformado en un vikingo, identidad cambiada.

![Output image (detailed prompt): Man transformed into a Viking, identity preserved](imgs/efcead2be7a2dd1a1055a43c3ffa331c3f402c95-832x1248.jpg)
*   **Imagen de salida (prompt detallado):** Hombre transformado en un vikingo, identidad preservada.

![Output image (focused prompt): Man's clothes changed to Viking warrior style, identity perfectly preserved](imgs/895a30be8db992e7dcbe76adfa5866dccd21d729-832x1248.jpg)
*   **Imagen de salida (prompt enfocado):** Ropa del hombre cambiada a estilo guerrero vikingo, identidad perfectamente preservada.

**Prompts vagos reemplazan la identidad:**

*   **Prompt:** *"Transformar a la persona en un vikingo"* → Reemplazo completo de rasgos faciales, cabello y expresión

**Prompts detallados preservan la identidad:**

*   **Prompt:** *"Transformar al hombre en un guerrero vikingo mientras preserva sus rasgos faciales exactos, color de ojos y expresión facial"* → Mantiene la identidad central mientras cambia el contexto

**Prompts enfocados cambian solo lo que se necesita:**

*   **Prompt:** *"Cambiar la ropa para que sea un guerrero vikingo"* → Mantiene la identidad perfecta mientras solo modifica el elemento especificado

**¿Por qué sucede esto?**

El verbo "transformar" sin calificadores a menudo le indica a *Kontext* que se desea un cambio completo. Podría ser útil usar otras palabras, por ejemplo, en este contexto si quieres mantener aspectos específicos de la imagen original.

### Control de Composición

Cuando editas fondos o escenas, a menudo quieres mantener al sujeto exactamente en la misma posición, escala y pose. Los prompts simples a veces pueden cambiar algunos de esos aspectos.

**Prompts simples que causan cambios no deseados:**

*   **Prompt:** *"Ahora está en una playa soleada"* → Desplazamiento de la posición y escala del sujeto
*   **Prompt:** *"Ponlo en una playa"* → Cambio de ángulo de cámara y encuadre

![Input image: Person standing](imgs/e5eb5377e059d30f39521ebd1c1efb707603fb79-2048x3072.jpg)
*   **Imagen de entrada:** Persona de pie.

![Output image (simple prompt 'on a sunny beach'): Subject position and scale shifted](imgs/c3b6e9bfa4e899e88e72138de8abd53cfa77845a-832x1248.jpg)
*   **Imagen de salida (prompt simple 'en una playa soleada'):** Posición y escala del sujeto desplazadas.

![Output image (simple prompt 'put him on a beach'): Camera angle and framing changed](imgs/2c5171f135707b95d54fa64cfc314b48f65eb22d-832x1248.jpg)
*   **Imagen de salida (prompt simple 'ponlo en una playa'):** Ángulo de cámara y encuadre cambiados.

**Prompts precisos mantienen el posicionamiento exacto:**

*   **Prompt:** *"Cambiar el fondo a una playa manteniendo a la persona exactamente en la misma posición, escala y pose. Mantener la ubicación idéntica del sujeto, el ángulo de la cámara, el encuadre y la perspectiva. Solo reemplazar el entorno a su alrededor"* → Mejor preservación del sujeto

![Input image: Person standing (for precise background change)](imgs/e5eb5377e059d30f39521ebd1c1efb707603fb79-2048x3072.jpg)
*   **Imagen de entrada:** Persona de pie (para un cambio de fondo preciso).

![Output image (precise prompt): Background changed to beach, subject position preserved](imgs/99a68b57d0e08427fa96621f1ede6490f84cfd57-832x1248.jpg)
*   **Imagen de salida (prompt preciso):** Fondo cambiado a playa, posición del sujeto preservada.

**¿Por qué sucede esto?**

Las instrucciones vagas como *"ponlo en una playa"* dejan demasiado a la interpretación. *Kontext* podría elegir:

*   Ajustar el encuadre para que coincida con las fotos típicas de playa
*   Cambiar el ángulo de la cámara para mostrar más de la playa
*   Reposicionar al sujeto para que se ajuste mejor al nuevo entorno

### El estilo no se aplica correctamente

Al aplicar ciertos estilos, los prompts simples pueden crear resultados inconsistentes o perder elementos importantes de la composición original. Pudimos ver eso en el [ejemplo anterior](#using-prompts).

**Los prompts de estilo básicos pueden perder elementos importantes:**

*   **Prompt:** *"Hazlo un boceto"* → Aunque se aplica el estilo artístico, se pierden algunos detalles.

**Los prompts de estilo precisos mantienen la estructura:**

*   **Prompt:** *"Convertir a boceto a lápiz con líneas de grafito natural, sombreado cruzado y textura de papel visible"* → Preserva la escena mientras aplica el estilo. Puedes ver más detalles en el fondo, también aparecen más coches en la imagen.

![Input image: Street scene photo](imgs/bc3c5e495502dd23fd06d58c3a669d4328808910-1392x752.jpg)
*   **Imagen de entrada:** Foto de escena callejera.

![Output image (basic sketch prompt): Street scene as sketch, some details lost](imgs/9dd39c8f2dc8335b64c1772c2eb8e6b7359b3999-1392x752.jpg)
*   **Imagen de salida (prompt de boceto básico):** Escena callejera como boceto, algunos detalles perdidos.

![Output image (precise sketch prompt): Street scene as detailed pencil sketch](imgs/3c3bb1f4d1d05fa6b716e2f6d7e1d177dbf01d88-1392x752.jpg)
*   **Imagen de salida (prompt de boceto preciso):** Escena callejera como boceto a lápiz detallado.

## Resumen de Mejores Prácticas

*   **Sé específico**: El lenguaje preciso da mejores resultados. Usa nombres de colores exactos, descripciones detalladas y verbos de acción claros en lugar de términos vagos.
*   **Empieza simple**: Comienza con los cambios principales antes de añadir complejidad. Prueba primero las ediciones básicas y luego construye sobre los resultados exitosos. Kontext puede manejar muy bien la edición iterativa, úsala.
*   **Preserva intencionalmente**: Indica explícitamente lo que debe permanecer inalterado. Usa frases como *"mientras mantiene los mismos [rasgos faciales/composición/iluminación]"* para proteger elementos importantes.
*   **Itera cuando sea necesario**: Las transformaciones complejas a menudo requieren múltiples pasos. Divide los cambios drásticos en ediciones secuenciales para un mejor control.
*   **Nombra los sujetos directamente**: Usa "la mujer con el pelo corto y negro" o "el coche rojo" en lugar de pronombres como "ella", "eso" o "esto" para obtener resultados más claros.
*   **Usa comillas para el texto**: Cita el texto exacto que deseas cambiar: `Reemplazar 'joy' con 'BFL'` funciona mejor que las descripciones generales de texto.
*   **Controla la composición explícitamente**: Cuando cambies fondos o configuraciones, especifica *"mantener el ángulo de la cámara, la posición y el encuadre exactos"* para evitar un reposicionamiento no deseado.
*   **Elige los verbos con cuidado**: *"Transformar"* podría implicar un cambio completo, mientras que *"cambiar la ropa"* o *"reemplazar el fondo"* te da más control sobre lo que realmente cambia.

**Recuerda**: Ser más explícito nunca está de más si el número de instrucciones por edición no es demasiado complicado.
