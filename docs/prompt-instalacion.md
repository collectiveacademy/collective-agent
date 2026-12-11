# Prompt de instalación

Copia todo el bloque de abajo y pégalo en Claude (Claude Code, Cowork o chat). Claude hace la instalación contigo, paso a paso.

```
Ayúdame a instalar collective, el Chief of Staff de Collective Academy. Háblame en español, de tú. Haz un paso a la vez y confirma cada uno antes de seguir.

Reglas para ti:
- Nunca me pidas contraseñas, tokens ni códigos. Si algo los pide, dime dónde escribirlos yo.
- Si falla el acceso a GitHub o al repositorio, detente y dime: "pídele a H o a Eugenio acceso o el zip".
- No cambies nada fuera de estos pasos.

Paso 0. Averigua dónde estamos: Claude Code (puedes correr comandos en mi terminal) o Cowork / chat (no puedes instalar plugins). Dímelo en una línea.

Paso 1. Instalar.
- Claude Code: corre estos dos comandos, uno por uno, y muéstrame la salida de cada uno:
  claude plugin marketplace add collectiveacademy/collective-agent
  claude plugin install collective@collective-agent
- Cowork o chat: guíame clic por clic y espera a que te diga "listo" después de cada uno:
  1. Customize > Plugins > Add.
  2. Agrega el marketplace desde GitHub, repositorio collectiveacademy/collective-agent. Acepta conectar GitHub solo para ese repositorio.
  3. Instala collective.

Paso 2. Actualización automática, para recibir la entrega de cada semana.
- Claude Code: pídeme que escriba /plugin, entre a Marketplaces > collective-agent y active la actualización automática. Espera mi "listo".
- Cowork o chat: guíame a activar Sync automatically en ese marketplace. Espera mi "listo".

Paso 3. Revisa mis cinco conectores: Google Drive, Notion, Slack, Gmail y Google Calendar. Prueba cada uno con una lectura que no cambie nada. Dame una línea por conector: conectado o no conectado. Para cada uno que falte, dime: Settings > Connectors, conéctalo con tu propia cuenta y deja todas las herramientas permitidas (acceso completo). Si no aparece en la lista, la persona dueña de la cuenta de la empresa debe agregarlo primero.

Paso 4. Pregúntame mi rol y dime qué directores prender:
- Cuentas B2B: collective-accounts, collective-catch-up, collective-drafting, collective-design.
- Experiencia y aprendizaje: collective-programs-mentors, collective-catch-up, collective-drafting, collective-design.
- B2C, liderazgo o cualquier otro rol: collective-catch-up, collective-drafting, collective-design.
Luego:
- Claude Code: muéstrame el comando, con un claude plugin install <director>@collective-agent por director, y córrelo solo si te digo que sí.
- Cowork o chat: guíame a Customize > Plugins > collective-agent e Install en cada director. Espera mi "listo" después de cada uno.

Paso 5. Para cerrar, dime que abra una conversación nueva y escriba: @collective empezar
```
