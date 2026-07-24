# Nola Personal Brand OS

Sistema operativo de contenido para posicionar la marca personal de Mateo Gaviria y convertir la experiencia operativa de Nola Labs en crecimiento, autoridad y activos de audiencia.

## Objetivo de 90 días

- Periodo inicial: 27 de julio de 2026 a 25 de octubre de 2026.
- Norte principal: llevar Instagram de 703 a 5.000 seguidores.
- Crecimiento requerido: 4.297 seguidores netos.
- Ritmo de referencia: 334 seguidores netos por semana.
- Objetivo secundario: consolidar autoridad en LinkedIn y crear una audiencia propia en Substack.
- Restricción: máximo 6 horas de trabajo de Mateo por semana.
- Regla: no publicar contenido que Mateo no aprobaría personalmente.

El objetivo de 5.000 seguidores es un objetivo ambicioso, no una garantía. El sistema optimiza las variables controlables: calidad, frecuencia, distribución, aprendizaje y velocidad de iteración.

## Decisión de canales

- **Instagram personal:** motor de crecimiento. No abrir una segunda operación activa para Nola Labs durante los primeros 90 días.
- **LinkedIn personal:** autoridad B2B, casos, marcos y construcción pública.
- **Substack:** profundidad, archivo intelectual y audiencia propia.
- **Nola Labs:** prueba empresarial detrás de la voz de Mateo. Reservar handles y construir presencia corporativa mínima, sin duplicar la producción editorial.

## Arquitectura recomendada

- **GitHub:** fuente de verdad del código, prompts, esquemas y documentación.
- **Codex:** construcción y mantenimiento mediante ramas y pull requests.
- **Supabase:** fuente de verdad de contenido, versiones, métricas, experimentos y evidencia sanitizada.
- **Notion:** interfaz editorial para Mateo y, más adelante, Tomás, Liz y Nicolás.
- **Google Drive:** almacenamiento de videos, audios, fotografías y exports.
- **Vercel:** dashboard, API y webhooks.
- **Make:** orquestación, programación y sincronización.
- **Krea:** apoyo visual, portadas y exploración creativa.
- **Substack:** publicación manual asistida en la primera fase.

## Flujo editorial

`captura -> enriquecimiento -> scoring -> selección -> borrador -> revisión -> aprobación -> programación -> publicación -> medición -> aprendizaje -> reutilización`

Nada se publica sin estado `approved`.

## Inicio

1. Lee `CODEX_START_HERE.md`.
2. Lee `AGENTS.md`.
3. Ejecuta las tareas de `tasks/` en orden.
4. No conectes credenciales de producción antes de que pasen los tests y exista aprobación humana.
5. No ingieras documentos de clientes. Usa únicamente tarjetas de evidencia sanitizada.

## Entregables incluidos

- Estrategia y guía de voz.
- Plan de 90 días.
- Playbooks por plataforma.
- Calendario operativo de 6 horas.
- Backlog inicial de contenido.
- Prompts de producción y control de calidad.
- Esquemas de datos y migración inicial de Supabase.
- Especificación de Notion.
- Tareas ejecutables para Codex.
- Registro de activos pendientes.
