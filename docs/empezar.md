# Empezar con @collective

## Qué hace
@collective es tu Chief of Staff. Hablas solo con él: escribe "@collective" y lo que necesitas. Busca y responde con fuentes en tu Drive, Notion, Slack, Gmail y Calendar. Te da tu día cuando lo pides ("@collective mi día" o "buenos días"), y cada mañana entre semana si lo activas en la configuración. Lleva tu tablero en Notion: lo que debes, lo que te deben y las decisiones pendientes. Redacta, envía y organiza por ti. Dibuja diagramas y diseña pantallas con el director de diseño. Ve solo lo que tú ves.

## Antes de empezar
- Un plan de Claude Pro o Max, con la app de escritorio (Cowork) o Claude Code.
- 15 minutos con tu contacto del piloto para la configuración.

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
2. En los permisos de cada conector, deja todas las herramientas permitidas. Acceso completo. En las herramientas que envían (mensajes, correo), elige **Always ask** (**Customize > Connectors > Permissions**): en el chat es tu respaldo.
3. Escribe "@collective empezar". Es una entrevista de unos diez minutos: revisa cada conector, revisa también Docs, Sheets y Slides, te hace seis preguntas (tu rol, tu buena semana, tu trabajo recurrente, tu gente, cómo te gusta que responda y qué nunca debe hacer) y tu zona horaria, guarda tus notas en la memoria de Claude y una configuración en tu tablero, te lo demuestra con un borrador (no envía nada) te dice qué directores prender y te ofrece, solo si dices que sí, tu día cada mañana entre semana (esa ejecución solo lee).

En Claude Code, las notas viven en la carpeta donde trabajas.

## Siempre te pregunta antes
Antes de enviar un mensaje o correo, borrar, compartir, mover o cambiar muchas cosas a la vez, @collective te muestra exactamente qué va a hacer y espera tu "sí". Lo demás que le pidas, lo hace y te dice qué cambió.

En Claude Code y Cowork, además, la app te pregunta antes de cada herramienta de un conector que envía, borra, comparte o mueve. Mientras @collective trabaja, el navegador y el control del equipo quedan bloqueados. El chat no tiene ese filtro: ahí solo cuenta la pregunta de @collective y tu **Always ask**.

## Directores: prender y apagar
Cada director hace un trabajo: ponerte al día, redactar, cuentas B2B, programas y mentores, diseño (diagramas, pantallas, diapositivas y documentos con diseño). Cada uno es un plugin. Lo que es para un cliente o tiene varias pantallas (deck, one-pager, interfaz) se diseña con la skill Impeccable; una gráfica o un diagrama en el chat, no.
- **Prender:** Cowork o chat, **Customize > Plugins > collective-agent** > instala `collective-<director>`. Claude Code: `claude plugin install collective-<director>@collective-agent`.
- **Apagar:** el mismo lugar, apágalo. Claude Code: `claude plugin disable collective-<director>@collective-agent`.
- Si pides algo de un director apagado, @collective te dice cuál prender y hace el trabajo como pueda.

## Tu propio director
Escribe "@collective crea un director". Te hace unas preguntas: qué trabajo, cuándo, qué lee, qué entrega. Lo guarda solo para ti, con el nombre `mi-<algo>`. En Claude Code queda en tu carpeta; en Cowork o chat te da un archivo zip para subir en **Customize > Plugins > Add > Upload plugin**. Si te funciona, te ofrece proponerlo al equipo.

## Comentarios
Escríbele a tu contacto del piloto, mientras no haya un canal.
