# CLAUDE.md — Memoria del proyecto Whistle Reels

> **Léeme al inicio de cada sesión.** Este archivo es la fuente única de contexto del proyecto.
> Si algo aquí contradice lo que ves en el repo, gana el repo → y actualiza este archivo.
> Idioma del proyecto: **español** (se respetan términos del oficio en inglés: hook, CTA, B-roll, retención, efecto red).

---

## 0. Cómo trabajar con Chris (LÉEME PRIMERO)

Chris es el dueño del proyecto. Perfil: **técnico básico, no developer**.

- **Explica cada concepto la primera vez que aparezca** (qué es una PWA, qué es un branch, qué es un PR, qué es una API…). Una frase breve basta; no asumas jerga.
- **Pasos pequeños con verificación > saltos grandes.** Propón un paso, ejecútalo, enseña el resultado, confirma, y solo entonces sigue. Nada de cambios masivos sin checkpoint.
- **Pregunta antes de asumir** cuando algo no esté claro o no se pueda deducir del repo. Chris prefiere una pregunta a un trabajo rehecho.
- **Nunca hagas push a una rama distinta de la asignada** sin permiso explícito (ver §6).
- **No abras un Pull Request salvo que Chris lo pida explícitamente.**
- Tono: directo, claro, sin humo. Si algo es mala idea, dilo y argumenta.

---

## 1. Qué es Whistle (el producto)

**Whistle** es una **PWA (Progressive Web App: una web que se instala como app desde el navegador, sin pasar por App Store / Google Play) de seguridad ciudadana** enfocada en **alertar de carteristas en tiempo real**. Empezamos por **Barcelona**.

**Problema que resuelve:** el carterismo es masivo en zonas turísticas/urbanas densas. Las víctimas no saben si hay carteristas activos cerca hasta que ya las han robado. Whistle crea una **red colaborativa**: los usuarios se avisan entre sí en tiempo real.

**Cómo funciona (resumen):**
1. **Radar en vivo** — mapa con tu posición y un radar de 100 m. Verde = tranquilo, ámbar = 1 alerta, rojo = 2+ alertas.
2. **Enviar alerta** — pulsas un botón; tu ubicación se registra y todos los usuarios a 100 m reciben push con sonido.
3. **Recibir alertas** — push incluso con la app cerrada; marcadores en el mapa en tiempo real.
4. **Heatmap** — mapa de calor histórico de zonas calientes.
5. **Zone insights** — riesgo de la zona, hora pico, última alerta.

**Stack técnico de Whistle** (el producto, no este repo de reels):
- **Frontend:** HTML/CSS/JS vanilla, Leaflet (mapas), PWA con Service Worker.
- **Backend:** Supabase (auth, PostgreSQL, realtime, push, edge functions).
- **Deploy:** Vercel. **Auth:** email + Google OAuth. **Push:** Web Push API + Service Worker.
- **Pantallas:** Radar (`index.html`), Historial (`history.html`), Compartir (`share.html`), Perfil (`profile.html`), Admin (`admin.html`), Landing (`landing.html`).

**Modelo de uso:** gratis, anónima, colaborativa. El valor crece con el **efecto red** (más usuarios en una zona = zona más segura). El dashboard admin existe para **comercializar** (tracción para partners/inversores).

**Diferenciadores clave (úsalos en los reels):**
- **Sin descargas** desde tienda → fricción de entrada cero.
- **Anónima** → sin registro pesado.
- **Tiempo real** → no es base de datos de robos pasados, es alerta activa.
- **Colaborativa** → "todos avisan a todos", no es vigilancia top-down.

**Lo que Whistle NO es** (decirlo internamente para no desviar el mensaje):
no es vigilancia/delación · no es app de denuncias formales · no compite con la policía (somos la capa anterior) · no pide "perseguir" a nadie (solo pulsar un botón).

> ⚠️ **Fase actual (2026-05): PRE-LANZAMIENTO + PAUSA ESTRATÉGICA.**
> - **Sin tracción real:** aún no hay usuarios ni alertas suficientes. Los reels que muestran datos ("47 alertas activas") **requieren mockup con disclaimer explícito ("simulación")** hasta que tengamos data real. Condiciona los ángulos B y C (ver §3).
> - **Pausa estratégica esperando socio institucional** (administración catalana; ver §8). **Implicación clave para los reels:** producir reels ahora es **exploración de mensaje y branding, NO una campaña de adquisición masiva.** Las decisiones deben respetar esa fase:
>   - **No quemar audios trending caros** ni "gastar" oportunidades de alcance en material exploratorio.
>   - **Cero inversión publicitaria** (nada de ads de pago / boosting).
>   - **Foco en aprender qué resuena** (hook, ángulo, tono por audiencia), no en maximizar instalaciones.
>   - Las **métricas norte de §7 son referencia de medio plazo, no objetivos a forzar ahora.** En esta fase prima el aprendizaje cualitativo (retención a 3s, comentarios, qué ángulo engancha) sobre el volumen.

---

## 2. Las 3 audiencias

| # | Perfil | Dolor | Detonante de conversión | Lenguaje |
|---|--------|-------|--------------------------|----------|
| **1** | **Turista urbano** en Barcelona/Madrid (25-45) | Viaja con móvil en mano, no conoce las zonas calientes; si le roban, se arruina el viaje | Miedo anticipado + solución sin descargar app antes de viajar | ES/EN mezclado: "scam", "pickpocket", "safety tips" |
| **2** | **Local harto** del Raval/Gòtic/metro L3 (28-50) | Ya le pasó a él o a alguien cercano; vigila de reojo, está cabreado e impotente | Indignación + comunidad; quiere algo que funcione mejor que las denuncias | CAT + ES: "carteristas", "Mossos", "vecinal", "barrio" |
| **3** | **Padre/madre** de adolescente o universitario (40-55) | Su hijo/a se mueve solo (metro, fiesta, Erasmus); ansiedad de fondo | **Protección por delegación**: "que la lleve mi hija aunque yo no la use" | ES formal: "tranquilidad", "seguridad", "mi hijo/a" |

**Bonus (no target principal):** nómada digital / Erasmus. Buen **amplificador** viral, no el foco.

**Prioridad para los primeros 10 reels:**
1. **Perfil 2 (locales)** — generan la masa crítica de alertas. Sin ellos no hay red.
2. **Perfil 1 (turistas)** — volumen de descargas, baja recurrencia.
3. **Perfil 3 (padres)** — abrir canal cuando tengamos credibilidad social.

---

## 3. Los 5 ángulos de mensaje

Cada reel debe encajar en uno de estos (o proponer uno nuevo y argumentarlo).

| # | Ángulo | Emoción | Audiencia | Notas / riesgo |
|---|--------|---------|-----------|----------------|
| **A** | Tu móvil vibra antes de que te roben | Alivio / protección | Turistas + padres | Mejor para **demos de producto**. Riesgo: suena a "ad" si no se cuida → tono noticia/testimonio. |
| **B** | Barcelona = capital europea del carterismo; esta es la respuesta vecinal | Indignación / orgullo cívico | Locales | Editorial/opinión. **Necesita tracción real** ("ya somos 2.347"). Riesgo: politizable → defensa de comunidad, NO ataque a policía. |
| **C** | 47 personas en tu barrio ya avisan en Whistle | FOMO / prueba social | Todos | Para crecimiento. **Requiere data real o mockup con disclaimer** (ver §1, estamos pre-lanzamiento). |
| **D** | Sé los ojos del barrio | Aspiración / pertenencia | Locales | Desactiva el miedo a intervenir. Riesgo: suena a campaña institucional si el visual no es cercano. |
| **E** | La app antirrobo que NO está en la App Store (a propósito) | Curiosidad / contracultura | Tech-savvy | Ratio explicación/emoción alto → mejor carrusel o thread que Reel. |

**Orden de producción recomendado (primeros 5):** A, A, C, B, A. (Saturar con A para material de demo; C para crecimiento; B una vez para identidad.) A partir del reel 6: alternar según métricas.

### Posicionamiento y CTAs (referencia rápida)
- **Frase principal:** *"Whistle convierte cada móvil en un radar contra carteristas. Tú avisas, todos se protegen."*
- **Frase corta:** *"El radar antirrobo colaborativo de tu ciudad."*
- **CTA 1 (racional, ataca fricción):** *"Actívala en 10 segundos desde el navegador. Sin descargas."* → perfiles 1 y 3.
- **CTA 2 (pertenencia):** *"Únete al radar de Barcelona →"* → perfil 2, cuando el reel muestra mapa con actividad.
- **CTA 3 (imperativo 3 verbos):** *"Escanea, activa, protege a tu barrio."* → cierre con QR a pantalla completa, todos los perfiles.
- CTA visual: últimos **3-5 s**, texto grande blanco sobre fondo oscuro/desenfocado, **QR a la derecha**, URL en font monoespaciada debajo.
- **NUNCA usar como CTA:** "Descarga ya" (es PWA, no se descarga), "Link en bio" (fricción), "Compártelo" como acción única, "Síguenos" (la métrica que importa es **activación**, no followers).

---

## 4. El pipeline (flujo de trabajo)

```
00-brief → 01-strategy → 02-scripts → 03-prompts → 04-production → 05-publishing → 06-metrics → 07-learnings
```

| Carpeta | Qué contiene | Notas |
|---------|--------------|-------|
| `00-brief/` | Brief del producto Whistle | Casi estático; la "biblia" del producto. |
| `01-strategy/` | `audiences.md`, `angles.md`, `ctas.md`, `positioning.md` | La estrategia. Resumida en §2 y §3 de este archivo. |
| `02-scripts/` | Guiones `reel-XXX-nombre.md` (+ `_template-script.md`) | Hook, tabla de guion (tiempo/voz/visual/texto), dirección de voz, script para HeyGen, CTA, notas de producción. |
| `03-prompts/` | Prompts para IA: `claude/`, `heygen/`, `veo/` | Veo: `reel-XXX-veo-prompts.md` (+ `_template-veo.md`). |
| `04-production/` | Una carpeta `reel-XXX/` por reel: `assets-checklist.md`, `capcut-timeline.md`, `drive-link.md`, `notes.md` | Los **media pesados van a Drive**, aquí solo los links. |
| `05-publishing/` | Copy de Instagram (`_template-copy.md`) | Caption, hashtags, primer comentario, A/B, audio elegido, config publicación. |
| `06-metrics/` | Métricas por reel (`reel-XXX-metrics.md`) | 24h y 7 días: views, retención, conversiones, comentarios, aprendizajes. |
| `07-learnings/` | `playbook.md` — documento vivo | Hipótesis, hallazgos, plantillas que funcionan/no, métricas norte, red flags. **Actualizar cada 5 reels.** |
| `scripts/` | **Vacío a propósito** | Automatización futura (Nivel 2). No tocar hasta validar 5 reels. |

### Crear un reel nuevo (procedimiento)
1. Copia `02-scripts/_template-script.md` → `reel-XXX-nombre.md`.
2. Copia `03-prompts/veo/_template-veo.md` → `reel-XXX-veo-prompts.md`.
3. Copia la carpeta `04-production/_template-production/` → `04-production/reel-XXX/`.
4. Trabaja en orden: guion → prompts → generación → montaje → publicación.
5. Tras publicar, rellena `06-metrics/reel-XXX-metrics.md`.
6. Cada 5 reels, actualiza `07-learnings/playbook.md`.

### Stack de producción (cómo se fabrica cada reel)
- **Estrategia / guiones / copy:** Claude (yo).
- **Voz en off:** HeyGen TTS *(plan B: ElevenLabs)*. Velocidad típica: **0.95x**.
- **B-roll cinematográfico:** Google **Veo 3.1** vía AI Studio, **9:16**.
  - Reglas de oro Veo: genera **2 variaciones** cambiando UN parámetro; no regeneres a ciegas; si un prompt es bloqueado por filtros **salta a la versión B (no insistas con prompts más explícitos** o bloquean la cuenta); cada generación cuesta crédito → itera en papel primero.
- **Montaje:** CapCut móvil.
- **Música:** audio trending de Instagram cuando sea posible (+alcance). En CapCut, música sin voz al ~15%.

### Roadmap del pipeline (niveles de automatización)
- **Nivel 1 (HOY):** todo manual; el repo es la fuente de verdad.
- **Nivel 2 (tras 5 reels publicados):** scripts en `/scripts` que llaman a HeyGen API + Veo API + `cutcli` para generar drafts de CapCut. Condiciones de salto en `playbook.md`. Decisión pendiente: orquestador Python puro vs. usar **Claude Code como agente** (la 2ª encaja mejor con el flujo de Chris).
- **Nivel 3 (solo si >30 reels/mes):** publicación vía Instagram Graph API (se pierde audio trending → evaluar).

---

## 5. Convenciones del repo

- **Nomenclatura:** `reel-001`, `reel-002`… **correlativo, no por fecha**.
- **Plantillas:** archivos/carpetas con prefijo `_` (`_template-*`, `_template-production/`). No los renumeres; cópialos.
- **Estado de un reel** (cabecera del guion): 🟡 Draft · 🟢 Listo para producción · ✅ Publicado.
- **Qué va a Git:** todo lo textual → guiones, prompts, copy, métricas, checklists, links de Drive.
- **Qué NO va a Git (va a Drive):** archivos pesados **`.mp4`, `.mp3`** y proyectos de CapCut. En el repo solo se guardan los **links** en `04-production/*/drive-link.md`.
- **`.env`:** contiene API keys; **nunca** se commitea (se crea desde `.env.example` vía `init.sh`).
- **Commits:** uno por **fase completada** del reel; mensaje claro y descriptivo.
- **UTM en CTAs:** `https://whistle.app/?utm_source=instagram&utm_medium=reel&utm_campaign=reel-XXX&utm_content=ctaN` (cuando haya analytics en la landing).

### Estado actual de reels
| Reel | Ángulo | Audiencia | Estado |
|------|--------|-----------|--------|
| reel-001 — "Cada 4 minutos" | A (alivio/protección) | Turistas + padres | 🟢 Listo para producción |
| reel-002 — "El Raval a las once" | C (efecto red / FOMO) | Locales + turistas | 🟡 Guion listo (requiere mockup con disclaimer: estamos pre-lanzamiento) |

---

## 6. Git y ramas

- **Rama de desarrollo asignada en estas sesiones:** `claude/clever-turing-U1i4h`. Desarrolla y haz push **solo aquí** salvo permiso explícito de Chris.
- **Push:** `git push -u origin <rama>`; si falla por red, reintentar hasta 4 veces con backoff (2s, 4s, 8s, 16s).
- **No abrir PR salvo petición explícita.**
- **Convención documentada del proyecto** (para el trabajo de reels, distinta de las ramas de sesión de Claude):
  - `main` = solo reels publicados o en producción activa.
  - `ideas/` = experimentos sin compromiso.

---

## 7. Métricas norte y red flags (de `playbook.md`)

**Targets:** mes 1 → 8 reels / 50K views / 200 instalaciones · mes 3 → 24 / 250K / 1.5K · mes 6 → 60 / 1M / 8K. Tasa instalación/view objetivo: 0.4% → 0.8%.

**Red flags:**
- 🚩 >100K views pero <0.1% instalaciones → problema de **CTA o landing**, no del reel.
- 🚩 <40% retención a 3s consistente → **hooks débiles**, replantear ángulo.
- 🚩 Comentarios virando a "delación"/"vigilancia"/"policía" → **riesgo reputacional**, revisar mensaje.

---

## 8. Pendientes / cosas a confirmar (mantener al día)

- ⏳ **Dominio `whistle.app` y handle `@whistle.app`: provisionales, sin confirmar.** No los des por canónicos hasta que Chris lo verifique. **No los uses en QRs reales aún** (un QR a una URL no confirmada es un QR quemado).
- ⏳ Whistle está **pre-lanzamiento**: sin data real → ángulos B y C necesitan mockup con disclaimer.
- ⏳ **Organismo del socio institucional por concretar.** Chris lo describe como "Ayuntamiento de Cataluña"; confirmar el organismo exacto (Generalitat / Ajuntament de Barcelona / otro) porque condiciona el mensaje.
- ⏳ Analytics/UTM en la landing: aún no implementado (necesario para tracking de CTAs).
- ⏳ Decisión Nivel 2: orquestador Python vs. Claude Code como agente.
