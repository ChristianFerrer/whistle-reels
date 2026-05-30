# Scripts — Pipeline Nivel 2 (futuro)

Esta carpeta queda **vacía a propósito** hasta que validemos 5 reels en Nivel 1.

## Cuándo poblarla

Cuando se cumplan las condiciones de `07-learnings/playbook.md` → sección "Cuándo saltar de Nivel 1 a Nivel 2".

## Qué irá aquí

```
scripts/
├── 01-generate-script.py      # Claude API → MD en 02-scripts/
├── 02-generate-voiceover.py   # HeyGen API → MP3 a Drive
├── 03-generate-broll.py       # Veo API → MP4s a Drive
├── 04-build-capcut-draft.py   # cutcli → draft listo para abrir en CapCut
├── 05-fetch-metrics.py        # IG Graph API → MD en 06-metrics/
├── reel.py                    # Orquestador: corre 01→04 con un comando
└── requirements.txt
```

## Stack tentativo

- Python 3.11+
- `anthropic` (Claude API)
- `httpx` (llamadas HeyGen + Veo APIs)
- `cutcli` (CLI externo instalado vía `curl -fsSL https://cutcli.com/install.sh | bash`)
- `python-dotenv` (gestión de `.env`)

## Comando final esperado

```bash
python reel.py --angle A --audience tourist --location "Las Ramblas"
# → genera todo y deja el draft de CapCut listo para revisar
```

## Decisión pendiente

¿Orquestador en Python puro o aprovechar **Claude Code como agente** que llame a las APIs con el repo como contexto? La segunda opción es más fluida con el workflow actual de Chris.

→ Discutir cuando llegue el momento.
