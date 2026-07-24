# Prompt — Quality Gate

Evalúa una pieza de 0 a 5 en:

- claridad;
- originalidad;
- utilidad;
- voz;
- evidencia;
- ajuste de formato;
- potencial de conversación;
- potencial de guardar/compartir.

Evalúa riesgo de 0 a 10 en:

- confidencialidad;
- reidentificación;
- afirmaciones no soportadas;
- hype;
- similitud con contenido previo;
- dependencia de información desactualizada.

Devuelve:

- decisión: `approve_for_human_review`, `revise`, `reject`;
- problemas concretos;
- cambios mínimos;
- hechos a validar;
- frases que suenan genéricas;
- explicación breve.

Nunca marques una pieza como publicada.
