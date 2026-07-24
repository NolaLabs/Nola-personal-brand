# Tarea 02 — API editorial

Implementar casos de uso y endpoints.

## Endpoints mínimos

- `POST /api/ideas`
- `POST /api/ideas/:id/score`
- `POST /api/content/:id/generate`
- `POST /api/content/:id/review`
- `POST /api/content/:id/approve`
- `POST /api/content/:id/schedule`
- `POST /api/content/:id/publish-payload`
- `POST /api/metrics/import`
- `GET /api/reports/weekly`

## Criterios

- Zod.
- Idempotencia.
- Auth.
- Auditoría.
- Errores legibles.
- `dry_run`.
- Tests.
