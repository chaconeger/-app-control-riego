 DOCUMENTO FINAL - APP CONTROL DE RIEGO (COMPLETO)
PANTALLA 1 - LISTA DE PARCELAS
text
+------------------------------------------+
| 12:30 PM                       [Batería]|
|------------------------------------------|
| PARCELA NORTE MAÍZ                       |
| +------------------------------------+   |
| | ▶️ RIEGO EN CURSO · 01:23:45       |   |
| +------------------------------------+   |
|                                 📊       |
|------------------------------------------|
| PARCELA SUR FRIJOL                       |
| +------------------------------------+   |
| | ⏸️ RIEGO EN PAUSA · 00:45:12       |   |
| +------------------------------------+   |
|                                 📊       |
|------------------------------------------|
| PARCELA ESTE GARBANZO                    |
| (Sin riegos activos)             📊      |
|------------------------------------------|
| PARCELA OESTE SORGO                      |
| (Sin riegos activos)             📊      |
|------------------------------------------|
|                                    ...   |
|                                   (scroll)|
|                                    ...   |
|------------------------------------------|
|                    [➕]                   |
+------------------------------------------+
INTERACCIONES PANTALLA 1
Elemento	Toque normal	Toque largo
Nombre de parcela	Abre P2 (inicia o continúa riego)	Menú Editar/Eliminar
▶️ Riego en curso	Abre P2 (modo PLAY)	-
⏸️ Riego en pausa	Abre P2 (modo PAUSA)	-
📊	Abre P3 (Historial)	-
➕	Abre P1.1 (Nueva parcela)	-
Menú contextual (toque largo en nombre):
text
+--------------------------+
|  ✏️ Editar parcela       |
|  🗑️ Eliminar parcela     |
+--------------------------+
Confirmación eliminar:
text
+-----------------------------------------------+
|  🗑️ ELIMINAR PARCELA                          |
|  ¿Eliminar "PARCELA NORTE MAÍZ"?              |
|  (Tiene 12 riegos guardados)                  |
|                                               |
|  +------------+  +------------+               |
|  |  CANCELAR  |  |  ELIMINAR  |               |
|  +------------+  +------------+               |
+-----------------------------------------------+
PANTALLA 1.1 - NUEVA/EDITAR PARCELA
text
+------------------------------------------+
| 12:30 PM                       [Batería]|
|------------------------------------------|
| ← VOLVER A P1                            |
|------------------------------------------|
| ===== NUEVA PARCELA =====                 |
|------------------------------------------|
| Nombre:                                   |
| +--------------------------------------+ |
| | [PARCELA 3]                         | |
| | (toca para cambiar)                  | |
| +--------------------------------------+ |
|------------------------------------------|
| Cultivo:                                 |
| +-------+ +-------+ +-------+ +-------+ |
| | MAÍZ  | | FRIJOL| |GARBANZO| | SORGO | |
| +-------+ +-------+ +-------+ +-------+ |
| +-------+                               |
| | OTRO  |  (toca y escribe)             |
| +-------+                               |
|------------------------------------------|
| Temporada:                               |
| +-------+ +-------+ +-------+ +-------+ |
| |2025-26| |2026-26| |2026-27| |2024-25| |
| +-------+ +-------+ +-------+ +-------+ |
| +-------+                               |
| | OTRA  |  (toca y escribe)             |
| +-------+                               |
|------------------------------------------|
| Surcos:                                  |
| +--------------------------------------+ |
| |              [200]                   | |
| | [-100] [-10] [-1] [+1] [+10] [+100]  | |
| | (toca número para escribir directo)   | |
| +--------------------------------------+ |
|------------------------------------------|
| +--------------------------------------+ |
| |          GUARDAR PARCELA             | |
| +--------------------------------------+ |
+------------------------------------------+
VALORES POR DEFECTO
Campo	Valor	Cómo se cambia
Nombre	"Parcela 3" (siguiente número)	Toca y escribe
Cultivo	Maíz	Toca botón de otro cultivo u "OTRO"
Temporada	2025-2026	Toca botón de otra temporada u "OTRA"
Surcos	200	Botones +/− o escribe directo
PANTALLA 2 - CONTROL DE RIEGO ACTIVO
text
+------------------------------------------+
| 12:30 PM                       [Batería]|
|------------------------------------------|
| PARCELA NORTE MAÍZ                       |
| 2025-2026 · 125 surcos                   |
|------------------------------------------|
| +----------+  +------+  +------+         |
| |[02:35:47]|  |⏸️PAUSA|  |▶️PLAY|         |
| |(parpadea)|  |(verde)|  |(gris)|         |
| +----------+  +------+  +------+         |
|------------------------------------------|
| +----------+  +----------+               |
| | INICIAR  |  | FINALIZAR|               |
| |  RIEGO   |  |   RIEGO  |               |
| +----------+  +----------+               |
|------------------------------------------|
| ⚪45  🔵12  🟢60  🟡8                      |
|------------------------------------------|
| +---+ +---+ +---+ +---+ +---+            |
| | 1 | | 2 | | 3 | | 4 | | 5 |            |
| |00:12|01:23|00:00|00:45|00:00|           |
| +---+ +---+ +---+ +---+ +---+            |
| +---+ +---+ +---+ +---+ +---+            |
| | 6 | | 7 | | 8 | | 9 | |10 |            |
| |02:15|00:32|01:47|00:00|00:00|           |
| +---+ +---+ +---+ +---+ +---+            |
| |11 | |12 | |13 | |14 | |15 |            |
| |00:00|00:00|00:00|00:00|00:00|           |
| +---+ +---+ +---+ +---+ +---+            |
|              ...                         |
|------------------------------------------|
| Del surco: [1]  Al surco: [125]          |
| ( )⚪ (●)🔵 ( )🟢 ( )🟡                    |
| [             APLICAR             ]      |
|------------------------------------------|
| ← VOLVER A P1                            |
+------------------------------------------+
⏱️ CRONÓMETRO TOTAL
Característica	Descripción
Avanza	Siempre que el riego esté en PLAY (haya o no surcos en azul)
Se detiene	En PAUSA o al FINALIZAR
Formato	HH:MM:SS hasta 24h, luego 1d 13:15:30
Parpadeo	Los dos puntos (:) parpadean cuando está en PLAY
Offline	Sigue avanzando aunque se cierre la app
🎨 INTERACCIÓN CON SURCOS
Tres formas de cambiar estados:
Método	Cómo funciona	Cuándo usarlo
Toque individual	Cada toque avanza al siguiente color en el ciclo	Ajustes finos, uno por uno
Deslizamiento	Deslizar el dedo sobre varios surcos contiguos	Cambios rápidos de grupos
Rango	Seleccionar rango y color, luego APLICAR	Cambios grandes y precisos
Ciclo de colores (progresivo por toque):
text
⚪ Gris (Pendiente)
    ↓ (1 toque)
🔵 Azul (En riego)
    ↓ (1 toque)
🟢 Verde (Terminado)
    ↓ (1 toque)
🟡 Amarillo (Omitido)
    ↓ (1 toque)
⚪ Gris (vuelve al inicio)
Tabla de toques necesarios:
Desde	Hacia	Toques
⚪ Gris	🔵 Azul	1
⚪ Gris	🟢 Verde	2
⚪ Gris	🟡 Amarillo	3
🔵 Azul	🟢 Verde	1
🔵 Azul	🟡 Amarillo	2
🔵 Azul	⚪ Gris	3
🟢 Verde	🟡 Amarillo	1
🟢 Verde	⚪ Gris	2
🟢 Verde	🔵 Azul	3
🟡 Amarillo	⚪ Gris	1
🟡 Amarillo	🔵 Azul	2
🟡 Amarillo	🟢 Verde	3
Deslizamiento:
Cambia todos los surcos contiguos por donde pasa el dedo

Cada surco avanza 1 estado por deslizamiento

Se puede deslizar varias veces sobre el mismo grupo

📋 COMPORTAMIENTO PAUSA/PLAY
Modo	PAUSA (⏸️)	PLAY (▶️)	Surcos	Cronómetro
PLAY	✅ Activo (verde)	❌ Gris	Modificables	✅ Avanza, parpadea
PAUSA	❌ Gris	✅ Activo (verde)	Solo visualización	❌ Detenido, sin parpadeo
✅ REGLAS IMPORTANTES
INICIAR RIEGO: Activa cronómetro, permite modificar

FINALIZAR RIEGO:

Todos los 🔵 azules → 🟢 verde (congelan tiempo)

Cronómetro se detiene

Todo se bloquea (solo scroll)

Se guarda en historial

Offline: Todo persiste aunque se cierre la app

Persistencia: Al reabrir, todo sigue exactamente igual

PANTALLA 3 - HISTORIAL DE RIEGOS
text
+------------------------------------------+
| 12:30 PM                       [Batería]|
|------------------------------------------|
| ← VOLVER A P1                            |
|------------------------------------------|
| === PARCELA NORTE MAÍZ - HISTORIAL ===   |
|------------------------------------------|
| +--------------------------------------+ |
| | 15/03/2026 · 09:15 - 11:30           | |
| | Duración total: 02:15:30             | |
| | Surcos: 125 · Promedio: 00:38:45     | |
| | ⚪ 0  🔵 0  🟢 117  🟡 8              | |
| +--------------------------------------+ |
|------------------------------------------|
| +--------------------------------------+ |
| | 10/03/2026 · 08:30 - 11:45           | |
| | Duración total: 03:15:15             | |
| | Surcos: 125 · Promedio: 00:41:22     | |
| | ⚪ 0  🔵 0  🟢 120  🟡 5              | |
| +--------------------------------------+ |
|------------------------------------------|
| +--------------------------------------+ |
| | 05/03/2026 · 10:00 - 12:20           | |
| | Duración total: 02:20:20             | |
| | Surcos: 125 · Promedio: 00:35:18     | |
| | ⚪ 0  🔵 0  🟢 113  🟡 12             | |
| +--------------------------------------+ |
|------------------------------------------|
| +--------------------------------------+ |
| |          EXPORTAR DATOS              | |
| +--------------------------------------+ |
+------------------------------------------+
CÓMO SE LLEGA
Desde P1: Tocar ícono 📊 junto a cada parcela

FILOSOFÍA DEL PROYECTO
Una parcela = un cultivo (simple, sin confusiones)

Botones grandes (fáciles de tocar en campo)

Todo funciona sin internet (offline first)

PAUSA: Congela todo (revisar sin miedo a equivocarse)

PLAY: Todo funciona normal

Tres formas de cambiar surcos: toque, deslizamiento, rango

Ciclo progresivo: cada toque avanza al siguiente color

Cronómetro con parpadeo: indica visualmente si está activo

Formato legible: 1d 13:15:30 para más de 24 horas

Persistencia: Al cerrar y abrir la app, todo sigue igual

FLUJO COMPLETO DE NAVEGACIÓN
text
P1 (Lista de parcelas)
├── Tocar nombre o botón de riego → P2 (Control de riego)
├── Tocar 📊 → P3 (Historial)
├── Tocar ➕ → P1.1 (Nueva parcela)
└── Toque largo en nombre → Editar/Eliminar (abre P1.1)

P1.1 (Nueva/Editar parcela)
└── Guardar → Vuelve a P1

P2 (Control de riego)
└── ← Volver a P1

P3 (Historial)
└── ← Volver a P1