# AGENTS.md

## Contexto

Este repositorio implementa un sistema editorial para Mateo Gaviria, CEO y fundador de Nola Labs. La tesis central es:

> Datos primero. IA después. La IA solo crea valor cuando entra a la operación, cambia comportamientos y afecta una métrica real.

## Prioridades del producto

1. Proteger la voz y reputación de Mateo.
2. Proteger la confidencialidad de clientes.
3. Reducir el tiempo operativo semanal.
4. Facilitar experimentación medible.
5. Automatizar tareas repetitivas, no el criterio.
6. Mantener un registro verificable de cada publicación.

## Reglas no negociables

- Nunca publiques sin `approved_by` y `approved_at`.
- Nunca uses nombres, logos ni datos que permitan identificar clientes.
- Nunca inventes cifras, testimonios, resultados, cargos o experiencias.
- Toda cifra debe apuntar a un registro de `evidence`.
- No uses documentos brutos de clientes como contexto de modelos.
- No registres secretos en código, logs, fixtures ni screenshots.
- No uses scraping o cookies de sesión para redes sociales.
- No automatices DMs, comentarios o engagement.
- Las publicaciones deben poder exportarse manualmente aunque una integración falle.
- El sistema debe funcionar en español.
- La zona horaria por defecto es `America/Bogota`.
- Las fechas deben almacenarse en UTC y mostrarse en la zona del usuario.
- Todos los cambios de estado deben quedar en auditoría.

## Stack preferido

- TypeScript estricto.
- Next.js con App Router.
- Supabase Postgres, Auth y Storage.
- Zod para validación.
- Pruebas unitarias y de integración.
- Playwright para flujos críticos.
- Vercel para despliegue.
- Webhooks firmados para Make.
- Adaptadores por proveedor para modelos y plataformas.

Codex debe verificar las versiones estables actuales antes de instalar dependencias.

## Arquitectura

Separar:

- `domain`: entidades, reglas y scoring.
- `application`: casos de uso.
- `infrastructure`: Supabase, Notion, Drive, Make y redes.
- `ui`: dashboard.
- `prompts`: plantillas versionadas.
- `evaluations`: datasets y criterios de calidad.

No acoplar reglas de negocio a un proveedor de IA.

## Estados de contenido

`captured`, `enriched`, `scored`, `selected`, `drafted`, `in_review`, `approved`, `scheduled`, `published`, `measured`, `archived`, `rejected`.

Transiciones prohibidas:

- `drafted -> scheduled`
- `in_review -> published`
- cualquier estado -> `published` sin aprobación
- `published -> drafted`

## Definición de terminado

Una tarea está terminada cuando:

- Cumple criterios de aceptación.
- Tiene pruebas.
- Pasa lint, typecheck y tests.
- No expone secretos.
- Incluye migraciones reversibles cuando aplique.
- Actualiza documentación.
- Explica decisiones relevantes en el PR.
- Mantiene exportación manual.
- Incluye estados de error útiles para usuarios no técnicos.

## Comandos

Codex debe crear y mantener comandos equivalentes a:

- `pnpm lint`
- `pnpm typecheck`
- `pnpm test`
- `pnpm test:e2e`
- `pnpm build`

No marques una tarea como completa si alguno falla.

## Voz de Mateo

La salida debe:

- sonar directa, cotidiana y clara;
- partir de experiencia operativa;
- explicar antes de impresionar;
- usar contradicciones reales, no polémica artificial;
- distinguir herramienta, proceso, sistema, adopción y resultado;
- reconocer límites y aprendizaje;
- evitar lenguaje grandilocuente.

Evitar:

- “revolucionario”, “game changer”, “el futuro es ahora”;
- exceso de emojis;
- frases vacías;
- estructuras repetitivas típicas de IA;
- promesas sin evidencia;
- fingir certeza;
- decir que todo necesita IA.

## Revisión de contenido

Antes de presentar un borrador, ejecutar:

1. validación de hechos;
2. validación de confidencialidad;
3. validación de voz;
4. validación de utilidad;
5. validación de formato por plataforma;
6. detección de similitud con contenidos anteriores;
7. comprobación de CTA;
8. comprobación de accesibilidad.

## Integraciones

Las integraciones deben implementarse como adaptadores reemplazables. Cada una debe soportar:

- modo `dry_run`;
- retries acotados;
- idempotencia;
- logs sin secretos;
- estados de error;
- test doubles;
- feature flag;
- exportación manual como fallback.
