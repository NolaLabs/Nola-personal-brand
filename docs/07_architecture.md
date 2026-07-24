# Arquitectura técnica

## Principios

- GitHub contiene código y configuración, no contenido confidencial.
- Supabase es la fuente estructurada de verdad.
- Notion es una interfaz, no la base canónica.
- Drive guarda archivos pesados.
- Make orquesta servicios.
- Vercel ejecuta UI y API.
- Cada integración es reemplazable.
- Todas las publicaciones tienen fallback manual.
- La aprobación es obligatoria.

## Componentes

### Dashboard

Vistas:

- Inbox de ideas.
- Pipeline editorial.
- Calendario.
- Revisión y aprobación.
- Evidencia.
- Experimentos.
- Métricas.
- Informe semanal.
- Configuración.

### API

Casos de uso:

- capturar idea;
- sanitizar entrada;
- puntuar;
- generar variantes;
- enviar a revisión;
- aprobar;
- crear payload de publicación;
- registrar resultado;
- importar métricas;
- generar informe.

### Supabase

Tablas principales:

- profiles;
- ideas;
- content_items;
- content_versions;
- evidence;
- sources;
- approvals;
- publications;
- metric_snapshots;
- experiments;
- experiment_assignments;
- audit_events;
- integrations.

### Notion

Bases:

- Content Pipeline.
- Idea Inbox.
- Evidence Cards.
- Experiments.
- Weekly Reviews.

### Drive

Estructura:

- `/Personal Brand OS/00 Inbox`
- `/Personal Brand OS/01 Raw Video`
- `/Personal Brand OS/02 Edited`
- `/Personal Brand OS/03 Carousels`
- `/Personal Brand OS/04 Approved`
- `/Personal Brand OS/05 Published`
- `/Personal Brand OS/06 Brand Assets`

### Make

Escenarios:

1. Notion idea -> API -> Supabase.
2. Drive upload -> crear asset -> avisar dashboard.
3. Aprobación -> generar payload.
4. Payload aprobado -> Instagram/LinkedIn.
5. Publicación -> registrar ID.
6. Métricas -> Supabase.
7. Informe semanal -> Notion y correo.
8. Fallo -> alerta y fallback manual.

## Publicación por canal

### Instagram

Usar cuenta profesional y conexión oficial. En V1, Make ejecuta Reels, fotos y carruseles solo después de aprobación.

### LinkedIn

Usar la integración oficial de Make para publicaciones de usuario. Mantener export manual.

### Substack

Generar paquete de publicación y programar manualmente. No usar cookies, scraping ni automatización de navegador.

## IA

Diseñar un adaptador con:

- proveedor;
- modelo;
- versión;
- prompt versionado;
- temperatura/configuración;
- input hash;
- output;
- evaluación;
- coste;
- latencia;
- estado.

No mezclar hechos y generación. La evidencia se recupera antes de redactar.
