# Whistle — Brief del Producto

## Qué es

Whistle es una **PWA (Progressive Web App) de seguridad ciudadana** enfocada en la alerta de carteristas en tiempo real. Funciona como una app instalable desde el navegador (sin tiendas de apps), desplegada en Vercel con backend en Supabase.

## Qué problema resuelve

El carterismo es un problema común en zonas turísticas y urbanas densas. Las víctimas no tienen forma de saber si hay carteristas activos cerca hasta que es demasiado tarde. Whistle crea una **red colaborativa de protección** donde los usuarios se avisan mutuamente en tiempo real.

## Cómo funciona

1. **Radar en vivo** — La pantalla principal muestra un mapa con tu ubicación y un radar animado de 100m. El radar cambia de color: verde (zona tranquila), ámbar (1 alerta), rojo (2+ alertas).
2. **Enviar alerta** — Si ves un carterista, pulsas el botón de alerta. Tu ubicación se registra y todos los usuarios cercanos (100m) reciben una notificación push con sonido.
3. **Recibir alertas** — Recibes notificaciones push incluso con la app cerrada. Los marcadores de alerta aparecen en el mapa en tiempo real vía Supabase Realtime.
4. **Heatmap** — Mapa de calor histórico que muestra las zonas con mayor actividad de carteristas.
5. **Zone insights** — Análisis de la zona actual: nivel de riesgo, hora pico, última alerta reportada.

## Pantallas

- **Radar** (`index.html`) — Mapa principal con radar, alertas en vivo, heatmap
- **Historial** (`history.html`) — Lista de alertas pasadas
- **Compartir** (`share.html`) — QR code + botones para compartir
- **Perfil** (`profile.html`) — Stats del usuario
- **Admin** (`admin.html`) — Dashboard KPIs, crecimiento, engagement, cobertura
- **Landing** (`landing.html`) — Captación de nuevos usuarios

## Stack técnico

- **Frontend:** HTML/CSS/JS vanilla, Leaflet para mapas, PWA con Service Worker
- **Backend:** Supabase (auth, PostgreSQL, realtime subscriptions, push, edge functions)
- **Deploy:** Vercel
- **Auth:** Email + Google OAuth vía Supabase Auth
- **Notificaciones:** Web Push API con Service Worker

## Modelo de uso

Gratuita, anónima y colaborativa. La propuesta de valor crece con el **efecto red**: cuantas más personas la usen en una zona, más segura es esa zona.

El dashboard admin está pensado para **comercialización** — métricas de usuarios activos, retención, engagement y cobertura geográfica para demostrar tracción a partners e inversores.

## Diferenciadores clave (para mensaje en reels)

- **Sin descargas** desde tienda → fricción de entrada cero
- **Anónima** → no requiere registro pesado
- **Tiempo real** → no es una base de datos de "robos pasados", es alerta activa
- **Colaborativa** → "todos avisan a todos", no es vigilancia top-down
