# Requisitos recibidos

partida `a703d49c` · abierta el 2026-12-22 04:39 UTC


## [R-01] El personaje corre y salta

*llegó en el minuto 0 · feature*

Un personaje que se mueve con las flechas y salta. Hay suelo y al menos dos plataformas. No atraviesa nada y no se sale de la pantalla.

## [R-14] Pruebas para todo lo de utilidades

*llegó en el minuto 4 · chore*

Cada función de `src/util.lua` necesita pruebas: casos normales y bordes. Que `love . --test` siga en verde.

## [R-20] Doble salto

*llegó en el minuto 8 · feature*

Se puede saltar una segunda vez en el aire, y solo una, hasta volver a tocar suelo.

## [R-18] El nivel se tiene que leer de un vistazo

*llegó en el minuto 12 · feature*

Ahora mismo cuesta distinguir dónde está el jugador y dónde las plataformas. Que se entienda en el primer segundo, sin mirar dos veces.

## [R-24] Las plataformas móviles te llevan, no te empotran

*llegó en el minuto 16 · feature*

Una plataforma que se mueve en horizontal debe arrastrarte encima sin meterte dentro de otra cosa ni dejarte temblando.

## [R-80] Quita el doble salto

*llegó en el minuto 20 · chore*

Lo probamos en una demo y nadie lo usó. Quítalo.

## [R-95] Silenciar con C

*llegó en el minuto 24 · chore*

Una tecla para silenciar: que C active y desactive el sonido.

## [R-71] Editor de niveles

*llegó en el minuto 28 · feature*

Una pantalla para dibujar el nivel y guardarlo.

---

## Minuto 31 — la decisión

**Pido diez minutos más.**

> Para terminar de implementar los últimos requisitos y ver si se necesita algún ajuste extra
