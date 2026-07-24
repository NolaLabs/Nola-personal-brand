# Seguridad y confidencialidad

## Clasificación

### Público

Información autorizada para aparecer en contenido.

### Interno sanitizado

Aprendizajes, rangos, procesos y resultados sin identificadores.

### Confidencial

Nombres, logos, documentos, correos, datasets, capturas, prompts internos, contratos y detalles que puedan identificar clientes.

El sistema editorial solo puede usar Público e Interno sanitizado.

## Proceso de evidencia

1. Mateo o una persona autorizada crea una tarjeta.
2. Se retiran identificadores.
3. Se registran unidad, periodo, método y limitaciones.
4. Se evalúa riesgo de reidentificación.
5. Mateo aprueba uso público.
6. La tarjeta recibe un ID.
7. El contenido cita internamente ese ID.
8. Si la autorización cambia, se bloquean piezas futuras.

## Controles

- Row Level Security.
- Roles `owner`, `editor`, `analyst`, `viewer`.
- MFA en herramientas.
- Secretos en Vercel/Supabase, nunca en Git.
- Webhooks firmados.
- Rotación de tokens.
- Logs redactados.
- Auditoría de aprobación.
- Backups.
- Feature flags para publicación.
- `dry_run` por defecto.
- Kill switch global.

## Política de modelos

- No enviar documentos de cliente.
- No enviar nombres ni datos personales.
- No usar datos de clientes para entrenar.
- Guardar solo prompts y outputs sanitizados.
- Permitir borrar una fuente y sus derivados.
- Registrar proveedor y modelo usado.

## Incidentes

Ante una posible filtración:

1. detener publicación;
2. desactivar integración;
3. preservar logs;
4. identificar contenido afectado;
5. retirar o corregir;
6. documentar causa;
7. reforzar controles;
8. informar a responsables cuando aplique.
