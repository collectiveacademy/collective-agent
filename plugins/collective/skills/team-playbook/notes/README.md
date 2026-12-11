# Notas del equipo

## Qué es una nota
Una nota explica cómo se hace un tipo de trabajo. Una nota, un tipo de trabajo. El nombre del archivo es el tipo de trabajo, por ejemplo `preparar-renovacion.md`.

Una nota no guarda lo que alguien leyó en Drive, Notion o Slack.

## Formato
Máximo 15 líneas, encabezado incluido. La línea 2 es siempre el encabezado: la fecha de la última revisión y cuántas personas confirmaron la nota. Sin nombres.
```
# <Tipo de trabajo>
actualizado: AAAA-MM-DD · confirmaciones: N

## Qué funciona
- ...

## Qué evitar
- ...
```
Frases cortas. Verbos en infinitivo o imperativo. Sin adornos.

## Vida de una nota
- Una propuesta nueva suma una confirmación a la nota del mismo tipo de trabajo, o crea la nota con una confirmación.
- Cada cambio actualiza `actualizado`.
- Una nota sin confirmación nueva en 90 días se propone para retirar. El integrador decide; nada se borra solo.
- Una propuesta rechazada se vuelve un caso de evaluación (`plugins/collective/evals/`).

## Quién integra
El integrador (the merger) es quien aparece en `mergers` de `skills/collective/policy.json`. Son tres aprobadores; cualquiera de ellos integra la entrega semanal.

Una propuesta llega al integrador por mensaje directo de Slack. Si Slack no está conectado, la persona pega el texto al integrador por el canal que use (correo, chat). El integrador corre la habilidad `tend` cada semana en el repositorio: junta las propuestas, corre `tools/scrub-check.sh`, revisa cada línea y hace el merge. Nada se integra solo. Cada merge semanal actualiza `released` en `policy.json`.

## Prueba de limpieza
Antes de proponer una nota, revisa que no tenga:
- nombres de personas, clientes, aprendices o empresas
- números, fechas o precios (la línea de encabezado es la única excepción)
- nombres de archivos, enlaces o canales
- citas de mensajes o documentos
- nada sobre el desempeño de alguien

Prueba final: una persona nueva en el equipo y un cliente podrían leerla sin problema.
