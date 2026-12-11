# Notas del equipo

## Qué es una nota
Una nota explica cómo se hace un tipo de trabajo. Una nota, un tipo de trabajo. El nombre del archivo es el tipo de trabajo, por ejemplo `preparar-renovacion.md`.

Una nota no guarda lo que alguien leyó en Drive, Notion o Slack.

## Formato
```
# <Tipo de trabajo>

## Qué funciona
- ...

## Qué evitar
- ...
```
Frases cortas. Verbos en infinitivo o imperativo. Sin adornos.

## Quién integra
El integrador (the merger) es quien aparece en `mergers` de `skills/collective/policy.json`. En la v1 es H.

Una propuesta llega por mensaje directo de Slack al integrador, desde cualquier superficie. El integrador corre `tools/scrub-check.sh`, revisa el texto y hace el merge. Nada se integra solo.

## Prueba de limpieza
Antes de proponer una nota, revisa que no tenga:
- nombres de personas, clientes, aprendices o empresas
- números, fechas o precios
- nombres de archivos, enlaces o canales
- citas de mensajes o documentos
- nada sobre el desempeño de alguien

Prueba final: una persona nueva en el equipo y un cliente podrían leerla sin problema.
