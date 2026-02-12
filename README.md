# love_card_web
## Arquitectura de la app

app/

App root, theme, routing (si lo necesitás).
Nada de lógica del amor aquí.

core/

Reutilizable y genérico (overlay girar, card shell, utils).
Si algo es “solo de love_card”, NO va aquí.

features/love_card/models

Solo data. Cero Flutter.
LoveConfig (startUtc, colores, textos)
LoveCounter (d/h/m/s)
features/love_card/state
Riverpod: estado y lógica sin UI.
love_timeline.dart: aquí viven los Duration y Interval (para no hardcodear números en UI/painters).
love_providers.dart: started, counter live, config.
features/love_card/presentation

UI y composición.

canvas/ = motor visual (CustomPaint).

painters/ = dibujo puro (sin providers, sin contexto).

widgets/ = textos/cta/typewriter.

geometry/

Reuso de paths y cálculos (corazones, distribución de copa frondosa, curvas).