# Catedral de Carne (*Cathedral of Flesh*) — Web Build

Versión jugable en navegador (**Rust + Bevy 0.20.1**, WebAssembly / WebGL2) de **`v0.7.4`** (Dark-fantasy Souls-lite Action RPG).

- **Jugar online:** https://semestralindiegames.github.io/cathedral-of-flesh-web/
- **Probar controles táctiles en escritorio:** añadir `?touch` a la URL.

### Novedades `v0.7.4` (corrección de animación de cofres e interactuables)
- **Corregida la sincronización de clips de 1 frame:** `tick_sprite_animators` ahora siempre actualiza `sprite.texture_atlas.index` cuando cambia respecto al frame del clip, arreglando cofres al abrirse, puertas, trampas de pinchos, altares consagrados y transiciones inmediatas de animación (con cache-busting `?v=0.7.4`).

### Novedades `v0.7.3` (motor WebAudio nativo sin cortes ni repeticiones)
- **Eliminado el bucle/corte de audio en web y móvil:** reemplazado `cpal`/`rodio` en `wasm32` (cuyos buffers de `46 ms` en el hilo principal se solapaban en eco permanente si un frame tardaba > `46 ms`) por un motor **WebAudio nativo** con reloj de hardware (`AudioBufferSourceNode` con `loop = true`).
- **Respaldo `.mp3` automático para Safari:** pistas `.ogg` para Chrome/Android/Firefox (looping sin costuras) y fallback automático a `.mp3` en iOS/macOS Safari.
- **Bundle aún más liviano:** sin `bevy_audio`/`rodio`/`cpal`/`symphonia` en WASM, bajando de `39.0 MiB` (`~9.5 MiB` gzip) a **`38.1 MiB` (`~9.2 MiB` gzip)**.
- **Transiciones suaves:** fades de `0.45s`/`0.55s`, ducking en menús/overlays, pitch dinámico en combates, tope de `12` voces SFX simultáneas y `suspend`/`resume` automático en `visibilitychange`.

### Novedades `v0.7.2` (resolución móvil, shader/UI optimizados, ícono fullscreen y audio móvil)
- **Cap real de resolución móvil (`#canvas-scaler`):** evita que `winit` renderice a resolución física DPR 2×/3× (~3M px), limitando el canvas a un máximo de `680×380` en móvil (y `1×` CSS px en pantallas HiDPI de escritorio) preservando la alineación exacta del puntero.
- **Bundle WebAssembly un 24% más liviano:** eliminadas features no usadas de Bevy (`bevy_pbr`, `bevy_post_process`, `bevy_anti_alias`, `bevy_gizmos_render`, `bevy_scene`, `debug`), bajando de `51.2 MiB` (`~12.1 MiB` gzip) a **`39.0 MiB` (`~9.5 MiB` gzip)**.
- **Iluminación 2D y CPU más livianas:** tope de `10` luces dinámicas en `wasm32`, shader `lighting_2d.wesl` con descarte por distancia² antes de `sqrt` y falloff polinómico sin ramas, viñeta duplicada del HUD eliminada y actualizaciones de UI/animaciones/enemigos solo al cambiar valores.
- **Ícono claro de pantalla completa:** reemplaza `"FS"` por íconos SVG de expandir/contraer (con soporte WebKit y ocultamiento automático si el navegador no soporta la API).
- **Audio desbloqueado en móvil:** intercepta y desbloquea el `AudioContext` de WebAudio (`resume()` + buffer silencioso inicial) en fase de captura en el primer gesto táctil/teclado y al volver a la pestaña.

### Novedades `v0.7.1` (rendimiento web, UI responsiva y controles móviles)
- **Batching de tiles por chunks (`16×16` `Mesh2d`):** reemplaza ~28,000 sprites individuales en la Catedral y 1,500 en la Arena por ~60 mallas agrupadas con material compartido.
- **Optimización WebGL2:** `Msaa::Off` en todas las cámaras 2D, DPR fijado a `1.0` en `wasm32`, límite de `20` luces dinámicas activas, reducción de brasas ambientales a `10` y compilación `opt-level = 2` (`51.2 MiB` raw / `~12.1 MiB` gzip).
- **UI responsiva (`UiScale`):** escalado automático al tamaño del viewport (`0.55×`–`1.15×`) y canvas a pantalla completa (`100dvw × 100dvh`).
- **Controles táctiles exclusivos para móvil:** detección automática por `pointer: coarse` / dispositivo móvil (o `?touch`), joystick analógico multitáctil con `setPointerCapture`, arco de botones (`ATK`, `DASH`, `ARCO`, `FUEGO`, `CURA`, `E`), barra superior (`MAPA`, `PAUSA`, `PAD`, `FS`) y aviso descartable de rotación en vertical.

### Novedades `v0.7.0` (migración completa a Rust + Bevy)
- **Motor Rust + Bevy 0.20.1 (`wasm32-unknown-unknown`):** renderizado pixel-art `480×270`, shader 2D de iluminación `lighting_2d.wesl` con curva Reinhard, audio WAV/OGG y guardado automático en `localStorage` del navegador.
- **Catedral de 15 salas interconectadas:** 19 puertas despejadas, tileset de biomas artesanal, órganos de tubos, calderas, haces de vitrales, 3 Fuentes de Sangre, 2 muros agrietados secretos, 3 Campanas de Resonancia (`+5%`/`+10%`/`+15%` daño y `+1` Fervor), Escriba Ciego interactivo y 13 cofres.
- **10 arquetipos de enemigos + 2 minijefes + jefe final:** `Crawler`, `Spitter`, `IronHusk`, `FleshLeech`, `BoneAcolyte`, `CinderHound`, `IronSeraph`, `BellWarden`, `ChoirInquisitor` y `BiomechanicalSpider`.
- **6 cinemáticas in-engine**, **Códice de 5 pestañas** (Ítems, Mapa de 15 salas, Bestiario, Archivo de 15 estelas, Penitencias), **Arena de pruebas** (6 modos), **ES/EN** en tiempo real y suite de accesibilidad.
- **Correcciones recientes:** textos de las 3 campanas, colapso/desvanecimiento visual de enemigos al morir, inventario ampliado a 24 casillas (llaves y reliquias ignoran límite y recuperación automática de llave/reliquias), triggers/IA de jefes y minijefes y paneo/bloqueo de salto accidental en cinemáticas.

### Controles
- `WASD` / Flechas: Moverse
- `Click Izq` / `Espacio` / `J`: Combo de espada de 3 golpes (mantener para Tajo Cargado)
- `Click Der` / `Q` / `L`: Disparar Arco (`1` Fervor)
- `Click Medio` / `C` / `2` / `U`: Fuego Explosivo (`2` Fervor)
- `Shift` / `K`: Dash con invulnerabilidad (Dash Perfecto `+1` Fervor)
- `E`: Interactuar (cofres, altar, puertas, estelas, Escriba Ciego)
- `F` / `1`: Usar Vial de Icor
- `I` / `Tab` / `M`: Códice y Mapa | `Esc`: Pausa y Ajustes
