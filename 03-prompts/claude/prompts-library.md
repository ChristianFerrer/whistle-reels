# Prompts Claude reutilizables — Whistle

Copy-paste para empezar conversaciones con Claude que ya tengan contexto Whistle.

---

## Prompt base (siempre primero)

```
Trabajo en Whistle, una PWA de seguridad ciudadana enfocada en alerta de carteristas en tiempo real, basada en Barcelona. Lee primero el brief y la estrategia:

[pegar contenido de 00-brief/whistle-brief.md]
[pegar contenido de 01-strategy/positioning.md, audiences.md, angles.md, ctas.md]

A partir de aquí, sigue las convenciones de tono y posicionamiento de esos documentos.
```

---

## Prompt — Generar nuevo guion de reel

```
Quiero un guion de reel Instagram para Whistle.

Parámetros:
- Ángulo: [A/B/C/D/E]
- Audiencia primaria: [perfil 1/2/3]
- Duración: [15-30] segundos
- Tono: [urgente noticia / cercano / cinematográfico]
- Contexto especial: [ej. "publicación durante temporada alta turística"]

Devuélvemelo en el formato exacto de 02-scripts/_template-script.md, listo para guardar como reel-XXX-nombre.md.
```

---

## Prompt — Generar prompts Veo a partir de un guion

```
Aquí está el guion de reel-XXX:

[pegar tabla de guion]

Convierte la columna "Visual" en prompts Veo 3.1 siguiendo:
- Versión A (apuesta) + Versión B (fallback) por plano
- Prompts en inglés
- Formato de 03-prompts/veo/_template-veo.md
- Marca con ⚠️ los planos que NO conviene hacer con Veo (POVs grabables a mano, UIs de mapa, animaciones abstractas)
```

---

## Prompt — Generar copy Instagram

```
Aquí está el reel-XXX:

Ángulo: [X]
Audiencia: [X]
Tabla de guion: [pegar]

Dame:
1. 3 versiones de caption Instagram (máx 125 chars cada una para feed limpio)
2. 8-12 hashtags mezclando volumen alto + nicho (mínimo 3 hashtags locales tipo #barcelona #raval #carteristas)
3. Primer comentario (texto largo si hace falta para extender contexto sin saturar caption)

Formato: 05-publishing/_template-copy.md
```

---

## Prompt — Analizar métricas de reels publicados

```
Aquí están las métricas de los últimos 5 reels:

[pegar contenido de 06-metrics/*.md]

Y aquí los guiones correspondientes:

[pegar contenido de 02-scripts/reel-XXX.md de esos 5]

Analiza:
1. Qué tipo de hook genera mejor retención a 3s
2. Qué ángulo está convirtiendo mejor a clicks de whistle.app
3. Qué deberíamos probar en los próximos 3 reels
4. Patrones que no estoy viendo

Actualiza 07-learnings/playbook.md con los hallazgos clave.
```

---

## Prompt — Validar antes de publicar

```
Revisa este reel antes de publicarlo:

Guion: [pegar]
Copy IG: [pegar]
Hashtags: [pegar]

Checklist:
- ¿El hook para el scroll en 1-2 segundos?
- ¿El CTA es claro y accionable?
- ¿Hay alguna ambigüedad que pueda interpretarse mal (delación, vigilancia, anti-policía)?
- ¿Los hashtags están alineados con la audiencia primaria?
- ¿Algo que mejore la conversión?

Devuelve: ✅ publicar tal cual / 🟡 ajustar antes (con cambios concretos) / 🔴 reescribir
```
