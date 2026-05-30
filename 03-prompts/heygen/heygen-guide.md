# HeyGen TTS — Guía operativa Whistle

## Setup (primera vez, ~5 min)

1. heygen.com → Login
2. **Create Video** → **Text to Speech** (no "Avatar Video")
3. Aspect ratio: irrelevante para audio, deja 9:16
4. **Language** → *Spanish (Spain)* (importante: NO Latin America)

---

## Elegir voz (hazlo bien UNA vez)

Filtra por *Spanish (Spain)* y prioriza:

- **Estilo:** "Newscaster" o "Authoritative"
- **Edad aparente:** 35-50
- **Género:** ambos funcionan
  - Masculina grave = autoridad clásica
  - Femenina firme = diferenciación (la mayoría de reels de seguridad usan voz masculina)

### Frases de test (probar con cada voz candidata)

- *"Cada cuatro minutos. Un robo en Barcelona."* ← test de pausas
- *"Whistle. Cien metros a la redonda."* ← test de pronunciación de marca

Si ninguna voz transmite urgencia (suelen sonar a "telenovela"), pasar a ElevenLabs.

### Voz elegida para Whistle

- **Nombre voz:** _[rellenar tras pruebas]_
- **ID HeyGen:** _[rellenar tras pruebas]_
- **Speed default:** 0.95x
- **Pitch:** default

---

## Plantilla de generación

1. Pega el guion del reel (sección "Script formateado" de `02-scripts/reel-XXX-*.md`)
2. **Speed:** 0.95x
3. **Pitch:** default
4. Generate → descarga MP3
5. Guarda como `whistle-reel-XXX-voz.mp3` en Drive (y link en `04-production/reel-XXX/drive-link.md`)

---

## Reglas de puntuación (críticas para el ritmo)

- **Punto (.)** = pausa de ~0.4s
- **Coma (,)** = pausa de ~0.2s
- **Puntos suspensivos (...)** = pausa dramática de ~0.7s
- **Salto de línea doble** = pausa de ~1s

**Ejemplo (reel-001):**
```
Cada cuatro minutos. Un robo en Barcelona.

Mano en el bolsillo. Cartera fuera. Ya está.
```

Los espacios entre bloques te dan respiración entre cambios visuales.

---

## Plan B — ElevenLabs

Si HeyGen no convence tras 3 voces probadas:

1. elevenlabs.io → registro free
2. **Voice Library** → filtra *Spanish* → etiquetas *News*, *Narration*, *Authoritative*
3. Voces a probar: *Mateo*, *Diego*, o cualquiera *Spanish (Spain)*
4. **Settings:** Stability 40, Similarity 75, Style 30
5. Generate → descarga MP3

**Coste:** $5-22/mes, claramente mejor calidad en español que HeyGen.

---

## Decisión documentada

| Reel | Voz usada | Plataforma | Notas |
|------|-----------|------------|-------|
| 001  |           |            |       |
| 002  |           |            |       |
