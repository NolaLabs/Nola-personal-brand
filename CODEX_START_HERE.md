# Codex — Start Here

## Misión

Construye la primera versión funcional del **Nola Personal Brand OS**. Debe reducir el tiempo entre una experiencia real de Mateo y una pieza aprobada, publicada y medida, sin convertir su voz en contenido genérico ni exponer información de clientes.

## Resultado esperado de la primera entrega

Una aplicación desplegable en Vercel, conectada a Supabase y preparada para sincronizar con Notion y Make, que permita:

1. Capturar ideas, notas, transcripciones y evidencia sanitizada.
2. Puntuar ideas según estrategia, utilidad, novedad, prueba y riesgo.
3. Generar variantes para Instagram, LinkedIn y Substack.
4. Mantener versiones y comentarios de Mateo.
5. Bloquear publicación sin aprobación explícita.
6. Exportar assets y payloads para Make.
7. Registrar métricas y experimentos.
8. Producir un informe semanal de aprendizajes.
9. Mantener trazabilidad entre una afirmación y su evidencia.
10. Evitar que nombres, logos o información identificable de clientes aparezcan en contenido.

## Instrucción inicial para Codex

> Lee `README.md`, `AGENTS.md`, todos los documentos de `docs/`, los esquemas y las tareas. Propón un plan de implementación por pull requests pequeñas. Empieza por `tasks/00_bootstrap.md`. Usa versiones estables actuales y verifica documentación oficial antes de elegir SDKs o APIs. No escribas credenciales en el repositorio. No construyas auto-publicación sin aprobación humana. Ejecuta tests, linters y validaciones antes de cada PR. Documenta decisiones y limitaciones.

## Orden de implementación

1. `tasks/00_bootstrap.md`
2. `tasks/01_database.md`
3. `tasks/02_editorial_api.md`
4. `tasks/03_notion_sync.md`
5. `tasks/04_dashboard.md`
6. `tasks/05_generation_pipeline.md`
7. `tasks/06_make_webhooks.md`
8. `tasks/07_platform_publishers.md`
9. `tasks/08_analytics.md`
10. `tasks/09_security_review.md`

## No objetivos de V1

- Scraping de cuentas o competidores.
- Automatización de DMs.
- Respuestas automáticas públicas.
- Browser automation con cookies de sesión.
- Ingesta automática de archivos de clientes.
- Publicación en Substack mediante métodos no oficiales.
- Creación automática de afirmaciones cuantitativas.
