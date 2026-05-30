# Whistle Reels

Pipeline de producción de Reels Instagram para **Whistle** — PWA de seguridad ciudadana enfocada en alerta de carteristas en tiempo real (Barcelona).

## Stack

- **Estrategia / guiones / copy:** Claude
- **Voz en off:** HeyGen TTS *(plan B: ElevenLabs)*
- **B-roll cinematográfico:** Google Veo 3.1 vía AI Studio
- **Montaje:** CapCut móvil
- **Versionado:** este repo
- **Media files (.mp4, .mp3):** Google Drive (links en `04-production/*/drive-link.md`)

## Flujo

```
00-brief → 01-strategy → 02-scripts → 03-prompts → 04-production → 05-publishing → 06-metrics → 07-learnings
```

## Cómo crear un reel nuevo

1. Copia `02-scripts/_template-script.md` → `reel-XXX-nombre.md`
2. Copia `03-prompts/veo/_template-veo.md` → `reel-XXX-veo-prompts.md`
3. Copia carpeta `04-production/_template-production/` → `reel-XXX/`
4. Trabaja en orden: guion → prompts → generación → montaje → publicación
5. Tras publicar, rellena `06-metrics/reel-XXX-metrics.md`
6. Cada 5 reels, actualiza `07-learnings/playbook.md`

## Convenciones

- Nomenclatura: `reel-001`, `reel-002`, etc. (correlativo, no por fecha)
- Un commit por fase completada del reel
- Branch `main` = solo reels publicados o en producción activa
- Branch `ideas/` = experimentos sin compromiso

## Estado actual

| Reel | Ángulo | Estado |
|------|--------|--------|
| reel-001 — "Cada 4 minutos" | A (alivio/protección) | 🟡 Listo para producción |
| reel-002 — "El Raval a las once" | C (efecto red) | 🟡 Guion listo |

## Roadmap pipeline

- **Hoy (Nivel 1):** generación manual, repo como fuente de verdad
- **Tras 5 reels publicados (Nivel 2):** scripts en `/scripts` que automatizan llamadas a HeyGen API + Veo API + cutcli para generar drafts de CapCut
- **Nivel 3 (solo si superamos 30 reels/mes):** publicación vía Instagram Graph API (perderemos audio trending — evaluar)
