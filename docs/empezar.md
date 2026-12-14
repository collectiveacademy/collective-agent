# Empezar con @collective

## Qué hace
@collective es tu Chief of Staff. Hablas solo con él: escribe "@collective" y lo que necesitas. Busca y responde con fuentes en tu Drive, Notion, Slack, Gmail y Calendar. Te da tu día ("@collective mi día" o "buenos días"). Lleva tu tablero en Notion: lo que debes, lo que te deben y las decisiones pendientes. Redacta, envía y organiza por ti. Dibuja diagramas y diseña pantallas con el director de diseño. Ve solo lo que tú ves.

## Antes de empezar
- Un plan de Claude Pro o Max, con la app de escritorio (Cowork) o Claude Code.
- 15 minutos con Eugenio para la configuración.

## Instalar
**Cowork o chat (app de Claude):**
1. **Customize > Plugins > Add**: agrega el marketplace desde GitHub, repositorio `collectiveacademy/collective-agent`. Acepta conectar GitHub solo para ese repositorio.
2. Instala **collective**.
3. Activa **Sync automatically**, para recibir cada versión nueva.

**Claude Code:**
```
claude plugin marketplace add collectiveacademy/collective-agent
claude plugin install collective@collective-agent
```
Luego `/plugin` > **Marketplaces** > `collective-agent` > activa la actualización automática.

## Conectar tus cuentas
1. **Settings > Connectors**: conecta Google Drive, Notion, Slack, Gmail y Google Calendar, cada uno con tu propia cuenta.
2. En los permisos de cada conector, deja todas las herramientas permitidas. Acceso completo. En las herramientas que envían (mensajes, correo), elige **Always ask** (**Customize > Connectors > Permissions**).
3. Escribe "@collective empezar". Es una entrevista de unos diez minutos: revisa cada conector, te hace seis preguntas (tu rol, tu buena semana, tu trabajo recurrente, tu gente, cómo te gusta que responda y qué nunca debe hacer), guarda tus notas en la memoria de Claude, te lo demuestra con un borrador (no envía nada) y te dice qué directores prender.

En Claude Code, las notas viven en la carpeta donde trabajas.

## Siempre te pregunta antes
Antes de enviar un mensaje o correo, borrar, compartir, mover o cambiar muchas cosas a la vez, @collective te muestra exactamente qué va a hacer y espera tu "sí". Lo demás que le pidas, lo hace y te dice qué cambió.

## Directores: prender y apagar
Cada director hace un trabajo: ponerte al día, redactar, cuentas B2B, programas y mentores, diseño (diagramas, pantallas, diapositivas y documentos con diseño). Cada uno es un plugin. Todo lo que vas a mirar (diapositiva, documento, one-pager, PDF) se diseña con la skill Impeccable.
- **Prender:** Cowork o chat, **Customize > Plugins > collective-agent** > instala `collective-<director>`. Claude Code: `claude plugin install collective-<director>@collective-agent`.
- **Apagar:** el mismo lugar, apágalo. Claude Code: `claude plugin disable collective-<director>@collective-agent`.
- Si pides algo de un director apagado, @collective te dice cuál prender y hace el trabajo como pueda.

## Tu propio director
Escribe "@collective crea un director". Te hace unas preguntas: qué trabajo, cuándo, qué lee, qué entrega. Lo guarda solo para ti, con el nombre `mi-<algo>`. En Claude Code queda en tu carpeta; en Cowork o chat te da un archivo zip para subir en **Customize > Plugins > Add > Upload plugin**. Si te funciona, te ofrece proponerlo al equipo.

## Comentarios
Escríbele a H o a Eugenio, mientras no haya un canal.
