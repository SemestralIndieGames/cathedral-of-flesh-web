# Catedral de Carne (*Cathedral of Flesh*) — Web Build

Versión jugable en navegador (Godot 4.7.2 HTML5 / WebAssembly, single-threaded) de **v0.3.1-alpha** (Souls-lite Action RPG).

- **Jugar online:** https://semestralindiegames.github.io/cathedral-of-flesh-web/

### Novedades `v0.3.1-alpha`
- **HUD ultra-compacto:** recuadro de jugador reducido a 3 filas compactas (`480×270`), barra del jefe abajo al centro y pausa/pantalla completa arriba a la derecha.
- **Ala del Horno señalizada:** acceso norte despejado (sin estandarte bloqueando el arco), braseros en las 5 salidas Norte/Sur, pista interactiva en `ReliquaryGate` y conectores en el minimapa (`I`/`Tab`).
- **Post-jefe explorable:** botón `SEGUIR EXPLORANDO` y contador `Salas: X/9` en la pantalla de Victoria.
- **Dificultad Souls-lite:** `BiomechanicalSpider` ahora tiene `1400 HP`, mayor daño/velocidad, abanicos de 5/7 orbes, nova radial 360° de 8 orbes y 2 `FleshLeech` en Fase II, más enemigos menores reforzados.
- **Audio renovado (sin síntesis procedural):** 3 pistas de música en loop generadas con Lyria 4 (`menu_theme`, `cathedral_ambient`, `boss_spider_theme`) y 29 efectos de sonido WAV generados con Gemini Omni 1.2 Flash (32 cues con alias), sincronizados con los sliders persistidos `Master`/`SFX`/`Music`.
- **Combate:** combo de espada de 3 golpes (recarga Fervor), Arco (`1` Fervor), Fuego explosivo con Quemadura DoT (`2` Fervor), Dash con i-frames y Dash Perfecto (`+1` Fervor).
- **Progresión Souls-lite:** Esencia, `BloodDrop` recuperable al morir, Altar con mejoras permanentes (Vitalidad / Poder / Fervor), 5 reliquias pasivas con 2 ranuras equipables y autoguardado `save_v1.json`.
- **Mapa expandido:** Catedral-Fábrica de 9 salas interconectadas, barreras orgánicas quemables, interruptor de arco, atajo circular, 5 estelas de lore y pestaña `MAPA` en el inventario.
- **Enemigos y Jefe:** `IronHusk` (armadura frontal + variante Élite en Cripta de Ceniza), `FleshLeech` (parasitario con sifón de icor) y `BiomechanicalSpider` mejorado (arco de telegrafía y Fase 2 acelerada).
- **Correcciones `v0.2.1-alpha`:** colisión física de proyectiles restaurada (`BurnableBarrier`, `BowSwitch` y muros), hitbox de `BowSwitch` alineado (`y = -6.0`, radio `14.0`) y corrección de texto `"Ala del Horno"`.

### Controles
- `WASD` / Flechas: Moverse
- `Click Izq` / `Espacio` / `J`: Combo de espada de 3 golpes (recarga Fervor)
- `Click Der` / `Q` / `L`: Disparar Arco (`1` Fervor)
- `Click Medio` / `C` / `2` / `U`: Fuego Explosivo (`2` Fervor)
- `Shift` / `K`: Dash con invulnerabilidad (Dash Perfecto `+1` Fervor)
- `E`: Interactuar (cofres, altar, puertas, estelas)
- `F` / `1`: Usar Vial de Icor
- `I` / `Tab`: Inventario y Mapa | `Esc`: Pausa y Ajustes
