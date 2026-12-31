# Catedral de Carne (*Cathedral of Flesh*) — Web Build

Versión jugable en navegador (**Rust + Bevy 0.20.1**, WebAssembly / WebGL2) de **`v0.7.0`** (Dark-fantasy Souls-lite Action RPG).

- **Jugar online:** https://semestralindiegames.github.io/cathedral-of-flesh-web/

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
