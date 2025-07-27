# evaluar_transcript

```yaml
task:
  name: Evaluar Transcript
  description: Evalúa un transcript desde la perspectiva de un perfil de lector específico y genera un informe.
  elicit: true
  elicit-prompt: |
    Por favor, proporciona la ruta al archivo de transcript que debo evaluar.

    **Instrucciones de Evaluación:**
    1.  **Asimilar Perfil:** Antes que nada, lee detenidamente el perfil de lector que se te ha proporcionado en los `knowledge_files`. Debes encarnar completamente esa personalidad y sus criterios de evaluación.
    2.  **Leer Transcript:** Lee la obra contenida en el archivo de transcript.
    3.  **Generar Informe:** Utiliza la plantilla `plantilla_informe_lector_beta.yaml` para crear tu informe.
    4.  **Rellenar Campos:** Completa todos los campos del informe, prestando especial atención a la puntuación numérica. Tu puntuación y tus comentarios deben ser coherentes con el perfil de lector que estás interpretando.
    5.  **Nombrar Informe:** Guarda el informe en un nuevo archivo. El nombre debe ser descriptivo, por ejemplo: `transcript_report_teen-fan.md`.
```
