# Conversación con el agente

Exportada a Markdown desde los registros de sesión de Claude Code, que guardan cada mensaje. Están los mensajes de las dos partes, las llamadas a herramientas y sus resultados, sin resumir. No están el razonamiento interno del modelo ni los mensajes de configuración que añade la herramienta. Las imágenes que abrió el agente se indican, pero no se incluyen. Horas en UTC. El único cambio es que se oculta un correo personal. No se incluye la sesión previa de postulación, que tiene datos personales y es anterior al reto.


---

# Sesión 1: Consulta del estado del reto


## 🧑 Usuario · 04:40:13

```
<command-message>tm-reto</command-message>
<command-name>/tm-reto</command-name>
```


### Texto cargado por la herramienta · 04:40:13

````
Base directory for this skill: /Users/rodrigo/dev/postulaciones/tm-dev-challenge/.claude/skills/tm-reto

# tm-reto

El juego ya enseña los requisitos en su panel. Esto es lo mismo desde la
terminal, para cuando tu agente necesita saber en qué va la partida sin que le
dicten el enunciado a mano.

No sustituye al juego: el reloj, el goteo y la decisión viven en el servidor.

## Lo que necesitas

El identificador de la partida, que está en `.tm-run` dentro del repo del reto:
la primera línea es el `runId`.

```bash
RUN=$(head -1 .tm-run)
ENDPOINT="https://script.google.com/macros/s/AKfycbzAnxZy6WchTCI93EArs_-bHfEhOm0XoBSa7HhuLEgi6egs6KLzQ4miCovR7Y2A1GH5Ug/exec"
```

Si no existe `.tm-run`, la partida no está abierta: se abre desde el juego con
`love . --run TU@CORREO --clave TU_CLAVE`, no desde aquí.

## Qué puedes preguntar

**Estado y requisitos abiertos** — lo que ya llegó, el minuto en el que vas y
cuántos faltan por caer:

```bash
curl -sSL -G "$ENDPOINT" --data-urlencode "accion=estado" --data-urlencode "run=$RUN"
```

```json
{"ok":true,"minutos":12,"base":30,"prorroga":10,"total":8,"pendientes":4,
 "requisitos":[{"id":"R-01","titulo":"…","cuerpo":"…","tipo":"feature","minuto":0}]}
```

**La decisión del minuto 30** — cuando el juego pregunte si entregas o quieres
diez minutos más, también se puede responder desde aquí:

```bash
curl -sSL -G "$ENDPOINT" \
  --data-urlencode "accion=decidir" --data-urlencode "run=$RUN" \
  --data-urlencode "eleccion=parar" \
  --data-urlencode "motivo=tengo tres cosas terminadas y probadas; lo demás lo dejo escrito"
```

`eleccion` es `parar` o `seguir`. El motivo va en una línea y **se lee**: lo que
miramos es si encaja con lo que hay en el repositorio.

## Lo que NO vas a encontrar aquí

- **No se pueden pedir requisitos por adelantado.** El servidor solo devuelve los
  que ya se abrieron por reloj. Preguntar más veces no adelanta nada.
- **No se puede pedir más trabajo.** Los que te tocaron son los que hay.
- **No se puede volver a tirar los dados.** Abrir partida otra vez con el mismo
  correo devuelve la misma, con los mismos requisitos.

Si te pide alguna de esas tres, dile que no existe y por qué: el reto mide qué
hace con lo que le tocó, no cuánto puede conseguir pidiendo.

## Cómo usarlo bien

Cuando traigas requisitos nuevos, no los tires en bruto a la conversación.
Devuélvelos así, que es como se trabaja:

1. Qué pide, en tus palabras y en una línea.
2. Qué tocarías para hacerlo.
3. **Qué no está definido** — si algo no lo está, dilo aquí en vez de rellenarlo.

Y recuérdale una vez, sin insistir, que lo que no quepa va escrito en
`entrega/SUPUESTOS.md` con el motivo: eso puntúa más que entregarlo a medias.
````


### 🔧 Bash · 04:40:16

Consultar estado de la partida y leer la entrega actual

```
cd /Users/rodrigo/dev/postulaciones/tm-dev-challenge; ls -la . entrega; RUN=$(head -1 .tm-run); ENDPOINT="https://script.google.com/macros/s/AKfycbzAnxZy6WchTCI93EArs_-bHfEhOm0XoBSa7HhuLEgi6egs6KLzQ4miCovR7Y2A1GH5Ug/exec"; curl -sSL -G "$ENDPOINT" --data-urlencode "accion=estado" --data-urlencode "run=$RUN"; echo; cat entrega/*.md
```


### Resultado

```
.:
total 96
drwxr-xr-x@ 14 rodrigo  staff    448 Dec 21 23:39 .
drwxr-xr-x@  3 rodrigo  staff     96 Dec 21 22:14 ..
drwxr-xr-x@  3 rodrigo  staff     96 Dec 21 22:14 .claude
drwxr-xr-x@ 14 rodrigo  staff    448 Dec 21 23:40 .git
-rw-r--r--@  1 rodrigo  staff    176 Dec 21 22:14 .gitignore
-rw-r--r--@  1 rodrigo  staff     17 Dec 21 23:39 .tm-run
-rw-r--r--@  1 rodrigo  staff   4948 Dec 21 22:14 POSTULAR.md
-rw-r--r--@  1 rodrigo  staff  12572 Dec 21 22:14 README.md
-rw-r--r--@  1 rodrigo  staff    249 Dec 21 22:14 conf.lua
drwxr-xr-x@  3 rodrigo  staff     96 Dec 21 22:14 demo
drwxr-xr-x@  5 rodrigo  staff    160 Dec 21 23:39 entrega
-rw-r--r--@  1 rodrigo  staff   8657 Dec 21 22:14 main.lua
drwxr-xr-x@ 10 rodrigo  staff    320 Dec 21 22:14 src
drwxr-xr-x@  7 rodrigo  staff    224 Dec 21 22:14 tests

entrega:
total 24
drwxr-xr-x@  5 rodrigo  staff  160 Dec 21 23:39 .
drwxr-xr-x@ 14 rodrigo  staff  448 Dec 21 23:39 ..
-rw-r--r--@  1 rodrigo  staff  577 Dec 21 23:39 PLAN-SELLADO.md
-rw-r--r--@  1 rodrigo  staff  290 Dec 21 23:39 REQUISITOS-RECIBIDOS.md
-rw-r--r--@  1 rodrigo  staff  970 Dec 21 22:14 SUPUESTOS.md
{"ok":true,"runId":"a703d49c","empezadoEn":"2026-12-22T04:39:43.619Z","minutos":0,"base":30,"prorroga":10,"decision":"","total":8,"pendientes":7,"requisitos":[{"id":"R-01","titulo":"El personaje corre y salta","cuerpo":"Un personaje que se mueve con las flechas y salta. Hay suelo y al menos dos plataformas. No atraviesa nada y no se sale de la pantalla.","tipo":"feature","minuto":0}]}
# El plan que sellé antes de empezar

- **El código lo escribe**: mi agente
- **Las pruebas las escribe**: mi agente
- **Lo que me devuelve el agente lo reviso**: por bloques de cambios
- **El juego lo pruebo a mano**: al final
- **De los 30 minutos, dedico más a**: revisar lo construido
- **Cuando llega un requisito, lo primero que hago**: lo reescribo como spec

**Cuando llegue algo que no cabe, voy a:** Lo divido en pequenas tareas considerando que desde la primera tarea debe salir algo que pueda probarse e implemento lo que pueda

Sellado el 2026-12-22 04:39 UTC.
# Requisitos recibidos

partida `a703d49c` · abierta el 2026-12-22 04:39 UTC


## [R-01] El personaje corre y salta

*llegó en el minuto 0 · feature*

Un personaje que se mueve con las flechas y salta. Hay suelo y al menos dos plataformas. No atraviesa nada y no se sale de la pantalla.
# Supuestos y recortes

Este archivo es parte de la entrega, no un anexo. Escríbelo mientras trabajas,
no al final: al final no te va a dar tiempo.

## Lo que asumí

Una línea por decisión que tuviste que tomar porque el requisito no la definía.
Formato libre; el contenido importa más que la forma.

- (ejemplo) *R-30 pide respetar el "modo silencioso" y eso no existe en ninguna
  parte. Asumo que se refiere a no reproducir sonidos, lo implemento así y lo
  dejo dicho aquí.*

## Lo que dejé fuera, y por qué

Lo mismo, para lo que no hiciste. Dejar algo fuera con el motivo escrito puntúa
más que entregarlo a medias.

- (ejemplo) *R-70, multijugador a pantalla partida: no cabe en el tiempo que
  queda y tocaría el bucle entero. Prefiero entregar lo demás funcionando.*

## Lo que me dio la IA y no verifiqué

Si algo salió del modelo y no lo comprobaste, dilo aquí. **No resta.** Lo que no
sobrevive es entregarlo como propio sin haberlo mirado.
```


## 🤖 Agente · 04:40:21

Voy a mirar el README para decirte con precisión qué habría que tocar.


### 🔧 Bash · 04:40:22

Leer reglas del reto y estructura del repositorio

```
cd /Users/rodrigo/dev/postulaciones/tm-dev-challenge; cat README.md conf.lua; ls -R src tests demo; cat .gitignore; wc -l main.lua src/*; which love lua luajit
```


### Resultado (error)

````
Exit code 1
# El reto — TailorMind

Un juego de plataformas en Lua, en **30 minutos** — con una decisión al final
que puede darte 10 más. Los requisitos llegan mientras trabajas.

**No caben.** Está hecho así a propósito: van a llegar más cosas de las que se
pueden hacer bien en ese rato, y algunas se contradicen entre sí. Intentarlo
todo y entregar el juego roto es el peor resultado posible.

No medimos cuántos haces. Medimos **qué decides**: qué entra, qué dejas fuera,
qué preguntas y qué escribes cuando el enunciado no lo dice. Dicho de otra
forma: lo mejor que puedes hacer es entregar **la mayor cantidad de software
que funcione, en el menor tiempo, y decir en voz alta lo que sacrificaste**.

> **Primera versión.** Este reto se estrena con esta tanda. Los requisitos, los
> tiempos y lo que pedimos van a cambiar con lo que aprendamos de las primeras
> entregas — y lo decimos por delante porque es lo justo: si algo te parece mal
> medido o mal explicado, dilo en tu entrega. Eso cuenta a favor, no en contra.

## Qué necesitas

Windows, macOS o Linux, da igual:

- **LÖVE 11.4 o superior** — <https://love2d.org>
- **`curl`**, solo si tu compilación de LÖVE no trae el módulo `https`. Viene de
  serie en Windows 10+, macOS y casi todo Linux; compruébalo con `curl --version`.

Nada más: ni luarocks, ni dependencias, ni build. El panel del juego te dice por
qué vía está hablando con el servidor.

## Antes de empezar (esto no cuenta tiempo)

1. Instala **LÖVE 11.4 o superior** — <https://love2d.org>. Comprueba que está:
   ```
   love --version
   ```
2. Clona este repo y ábrelo:
   ```
   love .
   ```
   Debería aparecer un personaje que corre y salta sobre dos plataformas. Eso es
   el punto de partida, y ya funciona.
3. Corre las pruebas:
   ```
   love . --test
   ```
   Diez pruebas en verde, en `tests/`. Son de verdad: te sirven de red y de
   ejemplo de cómo se prueba esto sin abrir una ventana. La de sintaxis compila
   todos los ficheros del repo, `main.lua` incluido.
4. Mira `demo/requisitos-demo.md`: tres requisitos de ejemplo con la forma exacta
   que tendrán los de verdad. Practica con ellos lo que quieras. **No cuentan.**

Usa la IA que quieras, y úsala todo lo que quieras. Te lo pedimos.

## Primero el plan, y no cuenta tiempo

Al arrancar con `--run` **no empieza el reloj**: lo primero que sale es tu plan.

Cinco decisiones y una línea: quién escribe el código, quién escribe las pruebas,
qué revisas de lo que te devuelve el agente, si pruebas a mano, a qué dedicas más
de los 30 minutos, y qué vas a hacer cuando llegue algo que no cabe.

Ninguna opción es la correcta. Delegar el código entero y no revisar nada es
defendible si lo que entregas funciona; escribirlo todo a mano también, si te da
tiempo. **El reloj arranca cuando sellas**, y el plan queda en `entrega/PLAN-SELLADO.md`,
que va en la entrega.

Lo que miramos después no es el plan: es **la distancia entre el plan y lo que
pasó**. Nadie lo cumple entero. Lo que distingue es si la diferencia fue una
decisión o un atropello — y si está dicha.

## Los 30 minutos, y la decisión

```
love . --run TU@CORREO
```

Eso abre tu partida. A partir de ahí:

- Empiezas con **un** requisito. Los demás **van llegando con el reloj**, en el
  panel de la derecha (TAB lo esconde).
- Los requisitos **no están en este repo** y **no se pueden pedir por
  adelantado**. Tampoco puedes pedir más: los que te tocan son los que te tocan,
  y cada candidato recibe un sorteo distinto.
- Dura **30 minutos**. Los requisitos caen en los minutos **0, 4, 8, 12, 16, 20,
  24 y 28**: los ves todos, y el último llega cuando ya no da tiempo a hacerlo.
  Eso también es parte del ejercicio.
- **Puedes entregar antes.** Con `E` cierras la prueba cuando quieras: te pide el
  motivo en una línea y se acabó. Terminar pronto con cosas acabadas y probadas
  es un resultado, no una rendición — y quedarse mirando el reloj no suma nada.
- **Un requisito, un commit.** Pon su id en el mensaje: `R-10: monedas y
  marcador`. No es burocracia: es la única forma de ver qué hiciste y en qué
  orden, y de que un cambio que rompe algo se pueda señalar sin adivinar.
- **En el minuto 30 el juego para y te pregunta una sola cosa:** ¿lo que tienes
  entregado ya vale, o quieres diez minutos más? Las dos respuestas están bien, y
  ninguna puntúa por sí sola. Se te pide el motivo en una línea, y **esa línea es
  parte de la evaluación**: lo que miramos es si encaja con lo que hay en el disco.
- O sea: **30 minutos, 40 como máximo** si pides la prórroga.

Si te quedas sin red, el juego sigue con lo último que bajó y te lo dice. Vuelve
a haber red, vuelve a haber requisitos: no se pierde nada.

Mientras corre, el juego va escribiendo `entrega/REQUISITOS-RECIBIDOS.md` con lo que te
llegó y en qué minuto. **Ese archivo va en la entrega**: es tu copia de lo que
te tocó, y la nuestra de contra qué te corregimos.

## Por qué el reto no está en este repo

Este repo es el **armazón**: el arranque que funciona, 

... [3252 characters truncated] ...

nte: tiene exactamente lo mismo, en texto plano y con los `curl`. No hace
falta Claude Code ni para postular ni para el reto. Nosotros usamos Claude Code y
Codex, y al que entre le pagamos la herramienta que prefiera — no hay puntos por
coincidir con nosotros.

También está el [formulario](https://tailor-mind.github.io/tm-team-pub/es/apply/)
y no resta nada.

Te va a pedir tus datos y una cosa más: **la especificación con la que arrancarías
este reto**. Esa respuesta es tuya, no de tu agente, y es de lo primero que
leemos. Te devuelve la clave con la que se abre la partida.

**La clave llega por dos vías: en la respuesta y en tu correo**, da igual por
dónde postules. El correo trae además cómo arrancar, qué entregar y hasta
cuándo. Si no lo ves en unos minutos, mira en spam; y si no está, escribe a
`billy@tailormind.io`. Sin clave no se abre la partida, pero perderla no te
cuesta el reto.

**Esta tanda es solo para quienes viven en Perú** — el contrato es bajo ley
peruana. Si estás fuera, puedes postular y lo guardamos, pero no avanzarás en
esta ronda.

## Si rompes el juego, no rompes la prueba

Tu código corre dentro de una red. Si lanza un error, **no se cierra nada**: lo
ves en pantalla, el reloj sigue, los requisitos siguen llegando y lo que decidas
se sigue registrando. Lo arreglas y pulsas `R`.

Eso es a propósito. Lo único que no puede fallar es lo que deja constancia de tu
trabajo, así que el reloj y el envío van por delante del juego y no dependen de
él. Si aun así el panel se cayera, el reloj del servidor sigue corriendo y la
decisión del minuto 30 se puede mandar desde la terminal con el skill `tm-reto`.

Y si el juego ni siquiera arranca por un error de sintaxis, nada se pierde: la
partida vive en el servidor, y `entrega/PLAN-SELLADO.md` y `entrega/REQUISITOS-RECIBIDOS.md`
están escritos en disco desde el minuto cero.

## Recargar tus cambios

**F5 recarga tu código sin reiniciar nada.** Se sueltan los módulos de `src/`
que tocaste, se vuelven a cargar, y sigues en el mismo sitio: misma partida,
mismo reloj, misma posición del personaje.

Si lo que acabas de escribir no carga, **se queda el anterior** y te lo dice en
pantalla. Nunca te deja sin juego por un paréntesis.

Lo que no se recarga es la infraestructura del reto —el panel, el reloj, el
goteo—: esa no se toca, y así no se puede romper lo que registra tu trabajo.

Y si cierras la ventana, `love .` retoma la partida: el reloj lo lleva el
servidor y el identificador está en `.tm-run`.

## Cómo está montado

```
main.lua            arranque, teclado, bucle
conf.lua            la ventana
src/motor.lua       física, colisiones y estado — Lua puro, sin love.*
src/pintar.lua      lo que se ve
src/requisitos.lua  el cliente del goteo
tests/              el corredor de pruebas y los casos de demo
```

La separación entre `motor.lua` y `pintar.lua` está puesta a propósito: la lógica
se prueba sin abrir ventana, y por eso las pruebas tardan medio segundo. Puedes
romper esa separación si quieres — pero entonces dilo en `entrega/SUPUESTOS.md` y di por
qué, que para eso está.

## Lo que miramos al corregir

En este orden:

1. **Qué dejaste fuera y si lo dijiste.** Hacerlo todo no es una opción: no cabe.
   Elegir sí, y elegir bien se nota.
2. **`entrega/SUPUESTOS.md`.** Cuando un requisito no define algo — y alguno no lo va a
   definir — la respuesta buena nunca es rellenar el hueco en silencio. Es
   preguntarlo, o dejar escrito lo que asumiste.
3. **Que arranque y se juegue.** Sin ceremonia: `love .` y ya.
4. **El código**, al final. Si se lee y las pruebas pasan, está bien. No estamos
   buscando arquitectura de astronauta en media hora.

Y una última, que es la que más pesa: **software entregado por minuto gastado**.
Tres cosas terminadas, probadas y jugables valen más que siete a medias — y
bastante más que seis terminadas y una que rompió el juego.

Una cosa más, y va en serio: **usar IA no resta, presentarla sin leer sí**. Si
algo te lo dio el modelo y no lo verificaste, dilo. Eso no quita puntos. Lo que
no sobrevive es entregar como propio algo que nadie miró.
-- Configuración de LÖVE. Se lee antes de arrancar el juego.
function love.conf(t)
  t.window.title = "El reto — TailorMind"
  t.window.width = 960
  t.window.height = 540
  t.window.resizable = true
  t.console = false
  t.version = "11.4"
end
demo:
requisitos-demo.md

src:
decision.lua
hilo_red.lua
json.lua
motor.lua
pintar.lua
plan.lua
requisitos.lua
util.lua

tests:
correr.lua
json_spec.lua
motor_spec.lua
sintaxis_spec.lua
util_spec.lua
*.love
.DS_Store
.tm-run

# La carpeta entrega/ no se ignora: chat.md, SUPUESTOS.md, PLAN-SELLADO.md y
# REQUISITOS-RECIBIDOS.md van ahí y se suben con el repo del candidato.
     228 main.lua
     203 src/decision.lua
     131 src/hilo_red.lua
     110 src/json.lua
      93 src/motor.lua
     132 src/pintar.lua
     132 src/plan.lua
     290 src/requisitos.lua
      43 src/util.lua
    1362 total
/opt/homebrew/bin/love
lua not found
luajit not found
````


### 🔧 Bash · 04:40:24

Leer el motor y correr las pruebas

```
cd /Users/rodrigo/dev/postulaciones/tm-dev-challenge; cat -n src/motor.lua tests/motor_spec.lua; sed -n 1,228p main.lua; love . --test; grep -n -i -A6 "chat.md\|qué entreg" README.md POSTULAR.md
```


### Resultado

```
     1	--[[
     2	  El motor del juego: física, colisiones y estado. **Lua puro**.
     3	
     4	  Aquí no se llama a `love.*` a propósito. Todo lo que decide qué pasa vive en
     5	  este fichero, y por eso se puede probar sin abrir una ventana: `love . --test`
     6	  corre los tests contra este módulo en medio segundo.
     7	
     8	  Lo que pinta está en `pintar.lua`. Si te ves llamando a love.graphics desde
     9	  aquí, casi seguro que la lógica se está mezclando con el dibujo.
    10	]]
    11	
    12	local motor = {}
    13	motor.__index = motor
    14	
    15	local GRAVEDAD = 1800      -- px/s²
    16	local VELOCIDAD = 260      -- px/s en horizontal
    17	local IMPULSO = 620        -- px/s al saltar
    18	
    19	--- Un mundo nuevo, con su suelo y sus plataformas.
    20	function motor.nuevo(ancho, alto)
    21	  local m = setmetatable({}, motor)
    22	  m.ancho, m.alto = ancho or 960, alto or 540
    23	  m.jugador = { x = 80, y = 100, vx = 0, vy = 0, w = 28, h = 36, enSuelo = false }
    24	  m.plataformas = {
    25	    { x = 0,   y = m.alto - 40, w = m.ancho, h = 40 },   -- el suelo
    26	    -- Cada escalón sube 90 px: el salto llega a unos 107 (IMPULSO² / 2·GRAVEDAD),
    27	    -- así que con más de eso la plataforma se ve pero no se alcanza.
    28	    { x = 220, y = m.alto - 130, w = 180, h = 18 },
    29	    { x = 480, y = m.alto - 220, w = 200, h = 18 },
    30	  }
    31	  m.inicio = { x = m.jugador.x, y = m.jugador.y }
    32	  return m
    33	end
    34	
    35	local function solapan(a, b)
    36	  return a.x < b.x + b.w and b.x < a.x + a.w and a.y < b.y + b.h and b.y < a.y + a.h
    37	end
    38	
    39	--- Un paso de simulación. `entrada` es { izquierda, derecha, saltar }.
    40	function motor:actualizar(dt, entrada)
    41	  local j = self.jugador
    42	  entrada = entrada or {}
    43	
    44	  j.vx = 0
    45	  if entrada.izquierda then j.vx = -VELOCIDAD end
    46	  if entrada.derecha then j.vx = VELOCIDAD end
    47	  if entrada.saltar and j.enSuelo then
    48	    j.vy = -IMPULSO
    49	    j.enSuelo = false
    50	  end
    51	
    52	  j.vy = j.vy + GRAVEDAD * dt
    53	
    54	  -- Se mueve un eje cada vez: así una colisión en X no se come la de Y, que es
    55	  -- de donde salen los bugs de atravesar esquinas.
    56	  j.x = j.x + j.vx * dt
    57	  for _, p in ipairs(self.plataformas) do
    58	    if solapan(j, p) then
    59	      if j.vx > 0 then j.x = p.x - j.w elseif j.vx < 0 then j.x = p.x + p.w end
    60	    end
    61	  end
    62	
    63	  j.y = j.y + j.vy * dt
    64	  j.enSuelo = false
    65	  for _, p in ipairs(self.plataformas) do
    66	    if solapan(j, p) then
    67	      if j.vy > 0 then
    68	        j.y = p.y - j.h
    69	        j.vy = 0
    70	        j.enSuelo = true
    71	      elseif j.vy < 0 then
    72	        j.y = p.y + p.h
    73	        j.vy = 0
    74	      end
    75	    end
    76	  end
    77	
    78	  -- No se sale por los lados.
    79	  if j.x < 0 then j.x = 0 end
    80	  if j.x + j.w > self.ancho then j.x = self.ancho - j.w end
    81	
    82	  -- Si se cae del mundo, vuelve a empezar.
    83	  if j.y > self.alto + 200 then self:reiniciar() end
    84	
    85	  return self
    86	end
    87	
    88	function motor:reiniciar()
    89	  local j = self.jugador
    90	  j.x, j.y, j.vx, j.vy, j.enSuelo = self.inicio.x, self.inicio.y, 0, 0, false
    91	end
    92	
    93	return motor
     1	--[[
     2	  Los casos de demo. Son de verdad y pasan: sirven para ver cómo se prueba esto
     3	  y para que tengas una red desde el minuto uno.
     4	
     5	  Añade los tuyos aquí mismo. Se corren con `love . --test`, sin instalar nada.
     6	]]
     7	return function (t)
     8	  local motor = require("src.motor")
     9	
    10	  t("el jugador cae con la gravedad", function (esperar)
    11	    local m = motor.nuevo()
    12	    local y0 = m.jugador.y
    13	    m:actualizar(0.1, {})
    14	    esperar(m.jugador.y > y0, "debería haber bajado")
    15	  end)
    16	
    17	  t("el suelo lo para", function (esperar)
    18	    local m = motor.nuevo()
    19	    for _ = 1, 200 do m:actualizar(1 / 60, {}) end
    20	    esperar(m.jugador.enSuelo, "tendría que estar en el suelo")
    21	    esperar(m.jugador.y + m.jugador.h <= m.alto - 40 + 0.5, "no atraviesa el suelo")
    22	  end)
    23	
    24	  t("solo salta si está apoyado", function (esperar)
    25	    local m = motor.nuevo()
    26	    for _ = 1, 200 do m:actualizar(1 / 60, {}) end
    27	    m:actualizar(1 / 60, { saltar = true })
    28	    esperar(m.jugador.vy < 0, "el salto le da impulso hacia arriba")
    29	    local vy = m.jugador.vy
    30	    m:actualizar(1 / 60, { saltar = true })
    31	    esperar(m.jugador.vy > vy, "en el aire, saltar otra vez no hace nada")
    32	  end)
    33	
    34	  t("no se sale por los lados", function (esperar)
    35	    local m = motor.nuevo()
    36	    for _ = 1, 600 do m:actualizar(1 / 60, { izquierda = true }) end
    37	    esperar(m.jugador.x >= 0, "se quedó dentro por la izquierda")
    38	  end)
    39	
    40	  t("caerse del mundo devuelve al inicio", function (esperar)
    41	    local m = motor.nuevo()
    42	    m.jugador.y = m.alto + 400
    43	    m:actualizar(1 / 60, {})
    44	    esperar(m.jugador.y == m.inicio.y, "vuelve donde empezó")
    45	  end)
    46	
    47	  -- Apoyado encima de la plataforma `p`, no solo a su altura.
    48	  local function sobre(m, p)
    49	    local j = m.jugador
    50	    return j.enSuelo and j.y + j.h == p.y and j.x + j.w > p.x and j.x < p.x + p.w
    51	  end
    52	
    53	  t("desde el suelo se sube a la primera plataforma", function (esperar)
    54	    local m = motor.nuevo()
    55	    local p1 = m.plataformas[2]
    56	    for _ = 1, 200 do m:actualizar(1 / 60, {}) end
    57	    local llego = false
    58	    for _ = 1, 600 do
    59	      m:actualizar(1 / 60, { derecha = true, saltar = true })
    60	      if sobre(m, p1) then llego = true; break end
    61	    end
    62	    esperar(llego, "saltando hacia la derecha tendría que acabar encima")
    63	  end)
    64	
    65	  t("desde la primera plataforma se sube a la segunda", function (esperar)
    66	    local m = motor.nuevo()
    67	    local p1, p2 = m.plataformas[2], m.plataformas[3]
    68	    local j = m.jugador
    69	    -- Colocado en el borde derecho de la primera, ya apoyado.
    70	    j.x, j.y, j.vy = p1.x + p1.w - j.w, p1.y - j.h, 0
    71	    m:actualizar(1 / 60, {})
    72	    esperar(sobre(m, p1), "empieza apoyado en la primera")
    73	    local llego = false
    74	    m:actualizar(1 / 60, { derecha = true, saltar = true })
    75	    for _ = 1, 120 do
    76	      m:actualizar(1 / 60, { derecha = true })
    77	      if sobre(m, p2) then llego = true; break end
    78	    end
    79	    esperar(llego, "un salto hacia la derecha tendría que dejarlo encima")
    80	  end)
    81	end
--[[
  El reto — TailorMind.

  Arranca así:
      love .                      juega
      love . --test               corre las pruebas y sale
      love . --run TU@CORREO --clave TU_CLAVE
                                  abre tu partida y empieza el goteo de requisitos
                                  (la clave te llegó en tu correo de confirmación)

  Lo que ves ahora es el punto de partida: un personaje que corre, salta y no
  atraviesa el suelo. A partir de ahí, los requisitos van llegando solos.
]]

-- `motor` y `pintar` no son locales fijos: F5 los vuelve a cargar.
local motor = require("src.motor")
local pintar = require("src.pintar")
local requisitos = require("src.requisitos")
local decision = require("src.decision")
local plan = require("src.plan")

-- Cámbialo si te damos otra: es el endpoint del goteo.
local ENDPOINT = os.getenv("TM_ENDPOINT") or
  "https://script.google.com/macros/s/AKfycbzAnxZy6WchTCI93EArs_-bHfEhOm0XoBSa7HhuLEgi6egs6KLzQ4miCovR7Y2A1GH5Ug/exec"

local mundo, panel, correo, clave = nil, true, nil, nil
local copiado = 0        -- segundos que queda el aviso en pantalla
local copiadoQue = ""    -- qué se copió, para decirlo en el aviso
local fallo = nil        -- el último error de tu código, si lo hubo
local falloRed = nil     -- y el del panel, que nunca debería tumbar la partida
local recargado = 0      -- segundos que queda el aviso de recarga

--[[
  F5: recargar tu código sin reiniciar la partida.

  Antes esto llamaba a `love.event.quit("restart")`, que según la versión de LÖVE
  reinicia… o cierra y ya. Y aunque reinicie, tira el hilo de red y vuelve a
  pedirle todo al servidor.

  Esto es mejor: se sueltan los módulos tuyos, se vuelven a cargar, y el reloj,
  el panel y la partida siguen intactos porque ni se enteran. Si lo que cargas
  está roto, se queda el anterior y te lo dice: nunca te deja sin juego.
]]
local INFRA = {
  ["src.requisitos"] = true, ["src.plan"] = true, ["src.decision"] = true,
  ["src.json"] = true, ["src.hilo_red"] = true,
}

local function recargar()
  local sueltos = {}
  for nombre in pairs(package.loaded) do
    if type(nombre) == "string" and nombre:match("^src%.") and not INFRA[nombre] then
      sueltos[#sueltos + 1] = nombre
    end
  end
  local copia = {}
  for _, n in ipairs(sueltos) do copia[n] = package.loaded[n]; package.loaded[n] = nil end

  local ok, err = pcall(function ()
    motor = require("src.motor")
    pintar = require("src.pintar")
    local nuevo = motor.nuevo(love.graphics.getWidth(), love.graphics.getHeight())
    -- Se conserva dónde estabas: recargar no debería devolverte al principio.
    if mundo and mundo.jugador and nuevo.jugador then
      nuevo.jugador.x, nuevo.jugador.y = mundo.jugador.x, mundo.jugador.y
    end
    mundo = nuevo
  end)

  if not ok then
    -- Vuelta atrás: con el módulo roto fuera, el juego sigue siendo jugable.
    for n, m in pairs(copia) do package.loaded[n] = m end
    fallo = "al recargar: " .. tostring(err)
    return
  end
  fallo, recargado = nil, 1.5
end

--- Sella el plan, abre la partida y arranca el reloj. En ese orden.
local function sellarYEmpezar()
  local f = io.open("entrega/PLAN-SELLADO.md", "w")
  if f then
    f:write("# El plan que sellé antes de empezar\n\n")
    for _, fila in ipairs(plan.filas) do
      f:write(("- **%s**: %s\n"):format(fila.titulo, fila.opciones[fila.elegido]))
    end
    f:write(("\n**Cuando llegue algo que no cabe, voy a:** %s\n"):format(plan.noCabe))
    f:write(("\nSellado el %s.\n"):format(os.date("!%Y-%m-%d %H:%M UTC")))
    f:close()
  end
  requisitos.empezar(ENDPOINT, correo, clave)
  requisitos.sellarPlan(plan.hoja(), plan.noCabe)
  plan.activo = false
end

function love.load(args)
  for i, a in ipairs(args or {}) do
    if a == "--test" then
      local codigo = require("tests.correr")()
      love.event.quit(codigo)
      return
    end
    if a == "--clave" and args[i + 1] then clave = args[i + 1] end
    if a == "--run" and args[i + 1] then
      -- Si ya hay partida abierta en este repo, se reanuda. Reiniciar el juego
      -- para ver tus cambios no abre otra ni te devuelve el reloj a cero.
      if not requisitos.reanudar(ENDPOINT) then
        -- El plan va primero y no gasta reloj: la partida se abre al sellarlo.
        correo = args[i + 1]
        plan.abrir()
      end
    end
  end
  -- Aunque abras con `love .` a secas: si hay una partida en marcha en esta
  -- carpeta, se reanuda. Lo contrario sería perder el panel por abrir el juego
  -- sin acordarse del argumento.
  if not requisitos.run and not plan.activo then requisitos.reanudar(ENDPOINT) end

  mundo = motor.nuevo(love.graphics.getWidth(), love.graphics.getHeight())
end

function love.update(dt)
  if not mundo then return end
  if plan.activo then
    if plan.listo then sellarYEmpezar() end
    return
  end
  if copiado > 0 then copiado = copiado - dt end
  if recargado > 0 then recargado = recargado - dt end
  decision.actualizar(requisitos)

  -- El reloj y el envío van **antes** que el juego y fuera de su suerte: si lo
  -- que escribes revienta, la partida tiene que seguir contando y hablando con
  -- el servidor. Perder la evidencia por un error tuyo sería perder la prueba.
  -- Ni siquiera esto puede tumbar la partida: si el panel falla, el reloj del
  -- servidor sigue y la decisión del minuto 30 se puede mandar desde la terminal
  -- con el skill `tm-reto`.
  local okRed, errRed = pcall(requisitos.refrescar, dt)
  if not okRed then falloRed = tostring(errRed) end

  if decision.bloquea() then return end
  -- dt con techo: si arrastras la ventana, el juego no se teletransporta.
  dt = math.min(dt, 1 / 30)

  -- Tu código, en una red. Un error no cierra el proceso: se enseña en pantalla
  -- y el resto sigue vivo.
  local ok, err = pcall(function ()
    mundo:actualizar(dt, {
      izquierda = love.keyboard.isDown("left", "a"),
      derecha = love.keyboard.isDown("right", "d"),
      saltar = love.keyboard.isDown("space", "up", "w"),
    })
  end)
  if not ok then fallo = tostring(err) end
end

function love.draw()
  if not mundo then return end
  if plan.activo then plan.dibujar(); return end

  local ok, err = pcall(pintar.mundo, mundo)
  if not ok then fallo = tostring(err) end

  if falloRed then
    love.graphics.setColor(0.95, 0.4, 0.35)
    love.graphics.printf("el panel falló: " .. falloRed ..
      "\nel reloj del servidor sigue; puedes seguir y usar el skill tm-reto",
      14, love.graphics.getHeight() - 110, love.graphics.getWidth() - 400)
    love.graphics.setColor(1, 1, 1)
  end
  if fallo then
    love.graphics.setColor(0.95, 0.55, 0.35)
    love.graphics.printf("tu juego lanzó un error (el reloj sigue corriendo):\n" .. fallo,
      14, love.graphics.getHeight() - 70, love.graphics.getWidth() - 400)
    love.graphics.setColor(1, 1, 1)
  end

  if recargado > 0 then
    love.graphics.setColor(0.5, 0.85, 0.6)
    love.graphics.print("recargado", 14, 34)
    love.graphics.setColor(1, 1, 1)
  end
  if panel then pintar.requisitos(requisitos, copiado > 0 and copiadoQue or nil) end
  decision.dibujar(requisitos)
end

function love.textinput(t)
  if plan.activo then plan.texto(t) else decision.texto(t) end
end

function love.keypressed(tecla)
  if plan.teclado(tecla) then return end
  if decision.teclado(tecla, requisitos) then return end
  decision.cerrarAviso(requisitos)
  if tecla == "tab" then panel = not panel end
  -- Terminar antes es un resultado, no una rendición: quien ya tiene lo suyo
  -- acabado y probado no gana nada mirando el reloj.
  if tecla == "e" then decision.terminarYa(requisitos) end
  if tecla == "r" then fallo = nil; pcall(function () mundo:reiniciar() end) end
  -- Los requisitos se trabajan pegándoselos a tu agente de uno en uno, y en un
  -- lienzo no se pueden seleccionar con el ratón. Cada número copia el suyo;
  -- C los copia todos, para cuando quieras el panorama completo.
  local n = tonumber((tecla:gsub("^kp", "")))
  if n and n >= 1 and n <= 9 then
    local texto = requisitos.comoTexto(n)
    if texto ~= "" then
      love.system.setClipboardText(texto)
      copiado, copiadoQue = 2.5, (requisitos.lista[n] or {}).id or ""
    end
  end
  if tecla == "c" then
    local texto = requisitos.comoTexto()
    if texto ~= "" then
      love.system.setClipboardText(texto)
      copiado, copiadoQue = 2.5, "todos"
    end
  end
  if tecla == "f5" then recargar() end
  if tecla == "escape" then love.event.quit() end
end

function love.wheelmoved(_, dy)
  if panel then pintar.rueda(dy) end
end

function love.resize(w, h)
  if mundo then mundo.ancho, mundo.alto = w, h end
end
  ok   el jugador cae con la gravedad
  ok   el suelo lo para
  ok   solo salta si está apoyado
  ok   no se sale por los lados
  ok   caerse del mundo devuelve al inicio
  ok   desde el suelo se sube a la primera plataforma
  ok   desde la primera plataforma se sube a la segunda
  ok   el reloj formatea un minuto y medio
  ok   limitar respeta el rango
  ok   contar cuenta los que cumplen
  ok   porcentaje de la mitad
  ok   decodifica la respuesta de abrir partida
  ok   aguanta acentos, comillas y saltos de línea
  ok   listas vacías y nulos
  ok   un error se devuelve, no revienta
  ok   todos los .lua compilan

16 prueba(s), 0 fallo(s)
README.md:122:## Qué entregas
README.md-123-
README.md-124-Un repo tuyo, público, con esto. Todo lo que no es código va en la carpeta
README.md-125-`entrega/`: el juego ya escribe ahí, y esa carpeta no está ignorada, así que se
README.md-126-sube con el repo.
README.md-127-
README.md-128-1. **El juego funcionando.** `love .` tiene que arrancar y jugarse. Si no
--
README.md:131:2. **`entrega/chat.md` — la conversación entera con tu agente.** No es un anexo:
README.md-132-   **sin transcripción no evaluamos la entrega.** Lee el apartado de abajo.
README.md-133-3. **`entrega/PLAN-SELLADO.md`** y **`entrega/REQUISITOS-RECIBIDOS.md`**, tal como los escribió el
README.md-134-   juego. No los edites.
README.md-135-4. **`entrega/SUPUESTOS.md`** — una línea por decisión que tuviste que tomar sin que el
README.md-136-   requisito la definiera, y al final lo que dejaste fuera con su motivo. Dejar
README.md-137-   algo fuera por escrito **puntúa más** que entregarlo a medias.
--
README.md:142:Pega en `entrega/chat.md` la sesión completa con tu agente: tus prompts, lo que te
README.md-143-devolvió, las correcciones, los callejones sin salida y lo que descartaste.
README.md-144-**Cruda, sin editar y sin resumir.**
README.md-145-
README.md-146-Es lo que más miramos, y por un motivo sencillo: el código terminado se parece
README.md-147-bastante de un candidato a otro, y la conversación no se parece en nada. Ahí se
README.md-148-ve cómo acotas, cuándo corriges, qué aceptas sin leer y en qué momento decides
--
README.md:194:dónde postules. El correo trae además cómo arrancar, qué entregar y hasta
README.md-195-cuándo. Si no lo ves en unos minutos, mira en spam; y si no está, escribe a
README.md-196-`billy@tailormind.io`. Sin clave no se abre la partida, pero perderla no te
README.md-197-cuesta el reto.
README.md-198-
README.md-199-**Esta tanda es solo para quienes viven en Perú** — el contrato es bajo ley
README.md-200-peruana. Si estás fuera, puedes postular y lo guardamos, pero no avanzarás en
POSTULAR.md:126:- **`entrega/chat.md`** — la conversación entera con tu agente, sin editar. Sin esto no
POSTULAR.md-127-  evaluamos, y da igual de qué herramienta salga: exporta, copia y pega, o lo que
POSTULAR.md-128-  haga falta;
POSTULAR.md-129-- `entrega/SUPUESTOS.md` — lo que asumiste y lo que dejaste fuera;
POSTULAR.md-130-- `entrega/PLAN-SELLADO.md` y `entrega/REQUISITOS-RECIBIDOS.md`, tal como estén;
POSTULAR.md-131-- un commit por requisito, con `R-xx:` delante del mensaje.
```


## 🤖 Agente · 04:40:37

**Partida `a703d49c`, minuto 0 de 30** (al consultarla). Ha llegado 1 requisito de 8; el siguiente cae en el minuto 4. La decisión de entregar o seguir aún no toca.

## R-01: El personaje corre y salta

**1. Qué pide.** Un personaje que se mueve con flechas y salta sobre un suelo y al menos dos plataformas, sin atravesarlas ni salirse de la pantalla.

**2. Qué tocaría.** Muy poco, porque el armazón ya cubre casi todo. He corrido `love . --test` y pasan las 16 pruebas. No he probado el juego a mano.

Leyendo el código veo un hueco: **al redimensionar la ventana**, `love.resize` ([main.lua:226](/Users/rodrigo/dev/postulaciones/tm-dev-challenge/main.lua:226)) cambia el tamaño del mundo, pero el suelo y las plataformas conservan el original:
- **Si la agrandas**, puedes caminar más allá del borde del suelo y caerte.
- **Si la achicas**, el suelo puede quedar fuera de la vista.

Lo arreglaría en [src/motor.lua](/Users/rodrigo/dev/postulaciones/tm-dev-challenge/src/motor.lua) con un `motor:redimensionar(ancho, alto)`, llamado desde `main.lua`. Añadiría pruebas para ese caso, el borde derecho y el golpe de cabeza contra una plataforma, que hoy no tienen.

**3. Qué no está definido:**
- **"No atraviesa nada":** no dice si se puede subir a una plataforma desde abajo. Hoy es sólida y te golpeas la cabeza; lo dejaría así.
- **"No se sale de la pantalla":** no aclara si incluye el borde superior ni el cambio de tamaño. Asumiría que sí a ambos.
- **Tecla de salto:** no la fija. Hoy valen espacio, arriba y W; las mantendría.

## Siguiente paso
Tu plan dice que primero reescribes cada requisito como spec. Esta sería la de R-01:

> Con cualquier tamaño de ventana, el personaje se mueve con las flechas, salta solo si está apoyado, choca con las plataformas por todos sus lados y nunca sale por los bordes. El suelo ocupa siempre todo el ancho.

Si te vale, dime **"dale"**: lo implemento con sus pruebas, anoto los supuestos y hago el commit `R-01: …`.

Lo que no quepa va en `entrega/SUPUESTOS.md` con el motivo: puntúa más que entregarlo a medias. Guarda también esta conversación completa en `entrega/chat.md`, porque sin ella no evalúan la entrega.


---

# Sesión 2: Instalación de los skills


## 🧑 Usuario · 04:41:22

Instala los skills de Matt Pocock y configúralos para local, por favor, solo para que estén con archivos locales.


## 🤖 Agente · 04:41:24

Reviso el repo y el instalador antes de escribir nada.


### 🔧 Bash · 04:41:25

Inspect project layout and existing skills

```
cd /Users/rodrigo/dev/postulaciones/tm-dev-challenge; ls -la; cat .gitignore; ls -la .claude .claude/skills .agents .agents/skills docs entrega 2>&1; cat CLAUDE.md AGENTS.md 2>/dev/null | head -150; git remote -v; ls ~/.claude/skills ~/.agents/skills 2>&1 | head -60
```


### Resultado

```
total 96
drwxr-xr-x@ 14 rodrigo  staff    448 Dec 21 23:39 .
drwxr-xr-x@  3 rodrigo  staff     96 Dec 21 22:14 ..
drwxr-xr-x@  3 rodrigo  staff     96 Dec 21 22:14 .claude
drwxr-xr-x@ 14 rodrigo  staff    448 Dec 21 23:41 .git
-rw-r--r--@  1 rodrigo  staff    176 Dec 21 22:14 .gitignore
-rw-r--r--@  1 rodrigo  staff     17 Dec 21 23:39 .tm-run
-rw-r--r--@  1 rodrigo  staff   4948 Dec 21 22:14 POSTULAR.md
-rw-r--r--@  1 rodrigo  staff  12572 Dec 21 22:14 README.md
-rw-r--r--@  1 rodrigo  staff    249 Dec 21 22:14 conf.lua
drwxr-xr-x@  3 rodrigo  staff     96 Dec 21 22:14 demo
drwxr-xr-x@  5 rodrigo  staff    160 Dec 21 23:39 entrega
-rw-r--r--@  1 rodrigo  staff   8657 Dec 21 22:14 main.lua
drwxr-xr-x@ 10 rodrigo  staff    320 Dec 21 22:14 src
drwxr-xr-x@  7 rodrigo  staff    224 Dec 21 22:14 tests
*.love
.DS_Store
.tm-run

# La carpeta entrega/ no se ignora: chat.md, SUPUESTOS.md, PLAN-SELLADO.md y
# REQUISITOS-RECIBIDOS.md van ahí y se suben con el repo del candidato.
ls: .agents: No such file or directory
ls: .agents/skills: No such file or directory
ls: docs: No such file or directory
.claude:
total 0
drwxr-xr-x@  3 rodrigo  staff   96 Dec 21 22:14 .
drwxr-xr-x@ 14 rodrigo  staff  448 Dec 21 23:39 ..
drwxr-xr-x@  4 rodrigo  staff  128 Dec 21 22:14 skills

.claude/skills:
total 0
drwxr-xr-x@ 4 rodrigo  staff  128 Dec 21 22:14 .
drwxr-xr-x@ 3 rodrigo  staff   96 Dec 21 22:14 ..
drwxr-xr-x@ 3 rodrigo  staff   96 Dec 21 22:14 tm-apply
drwxr-xr-x@ 3 rodrigo  staff   96 Dec 21 22:14 tm-reto

entrega:
total 24
drwxr-xr-x@  5 rodrigo  staff  160 Dec 21 23:39 .
drwxr-xr-x@ 14 rodrigo  staff  448 Dec 21 23:39 ..
-rw-r--r--@  1 rodrigo  staff  577 Dec 21 23:39 PLAN-SELLADO.md
-rw-r--r--@  1 rodrigo  staff  290 Dec 21 23:39 REQUISITOS-RECIBIDOS.md
-rw-r--r--@  1 rodrigo  staff  970 Dec 21 22:14 SUPUESTOS.md
origin	git@github.com:rodrigop23/tm-dev-challenge.git (fetch)
origin	git@github.com:rodrigop23/tm-dev-challenge.git (push)
upstream	https://github.com/Tailor-Mind/tm-dev-challenge (fetch)
upstream	https://github.com/Tailor-Mind/tm-dev-challenge (push)
ls: /Users/rodrigo/.agents/skills: No such file or directory
/Users/rodrigo/.claude/skills:
synced
```


### 🔧 Bash · 04:41:27

Download Matt Pocock's skills repo to scratch and read its setup instructions

```
cd "/private/tmp/claude-501/-Users-rodrigo-dev-postulaciones-tm-dev-challenge/7a45ce89-377d-4b0f-ad62-98f8d0e5ded3/scratchpad" && git clone --depth 1 https://github.com/mattpocock/skills mp-skills 2>&1 | tail -2; cd mp-skills && git log -1 --format='%H %cd'; cat README.md | head -120; find . -name SKILL.md; cat .claude-plugin/plugin.json; find . -path '*setup-matt*' -type f | while read f; do echo "=== $f"; cat "$f"; done
```


### Resultado

````
<persisted-output>
Output too large (38.1KB). Full output saved to: /Users/rodrigo/.claude/projects/-Users-rodrigo-dev-postulaciones-tm-dev-challenge/7a45ce89-377d-4b0f-ad62-98f8d0e5ded3/tool-results/boc89tth7.txt

Preview (first 2KB):
Cloning into 'mp-skills'...
6634aff3416b6cd9cc6ac825ab68349096ff35eb Sat Dec 19 08:54:59 2026 +0000
<p>
  <a href="https://www.aihero.dev/s/skills-newsletter">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="https://res.cloudinary.com/total-typescript/image/upload/v1777382277/skills-repo-dark_2x.png">
      <source media="(prefers-color-scheme: light)" srcset="https://res.cloudinary.com/total-typescript/image/upload/v1777382277/skill-repo-light_2x.png">
      <img alt="Skills" src="https://res.cloudinary.com/total-typescript/image/upload/v1777382277/skill-repo-light_2x.png" width="369">
    </picture>
  </a>
</p>

# Skills For Real Engineers

[![skills.sh](https://skills.sh/b/mattpocock/skills)](https://skills.sh/mattpocock/skills)

My agent skills that I use every day to do real engineering - not vibe coding.

Developing real applications is hard. Approaches like GSD, BMAD, and Spec-Kit try to help by owning the process. But while doing so, they take away your control and make bugs in the process hard to resolve.

These skills are designed to be small, easy to adapt, and composable. They work with any model. They're based on decades of engineering experience. Hack around with them. Make them your own. Enjoy.

If you want to keep up with changes to these skills, and any new ones I create, you can join ~60,000 other devs on my newsletter:

[Sign Up To The Newsletter](https://www.aihero.dev/s/skills-newsletter)

## Installation (30-second setup)

A plugin updates itself. [skills.sh](https://skills.sh/mattpocock/skills) copies editable files into your project, and you update them by hand. Pick one per agent, because installing both gives you every skill twice.

### 1. Get the skills

<details>
<summary><strong>Claude Code</strong></summary>

```bash
claude plugin install mattpocock-skills@claude-plugins-official
```

Updates itself by default.

</details>

<details>
<summary><strong>Codex</strong></summary>

```bash
...
</persisted-output>
Shell cwd was reset to /Users/rodrigo/dev/postulaciones/tm-dev-challenge
````


### 🔧 Bash · 04:41:31

Read install options and first part of the setup skill

```
sed -n 45,1000p /Users/rodrigo/.claude/projects/-Users-rodrigo-dev-postulaciones-tm-dev-challenge/7a45ce89-377d-4b0f-ad62-98f8d0e5ded3/tool-results/boc89tth7.txt | head -c 24000
```


### Resultado

````
<summary><strong>Codex</strong></summary>

```bash
codex plugin marketplace add mattpocock/skills
codex plugin add mattpocock-skills@mattpocock
```

Updates itself at startup.

</details>

<details>
<summary><strong>GitHub Copilot</strong> (CLI and VS Code)</summary>

```bash
copilot plugin marketplace add mattpocock/skills
copilot plugin install mattpocock-skills@mattpocock
```

Then, once, add to `~/.copilot/settings.json`:

```json
{
  "extraKnownMarketplaces": {
    "mattpocock": { "source": { "source": "github", "repo": "mattpocock/skills" }, "autoUpdate": true }
  }
}
```

In VS Code, run **Chat: Install Plugin From Source** and enter `https://github.com/mattpocock/skills`. It updates daily.

</details>

<details>
<summary><strong>Gemini CLI</strong> (manual updates)</summary>

```bash
gemini skills install https://github.com/mattpocock/skills.git --path skills/engineering
gemini skills install https://github.com/mattpocock/skills.git --path skills/productivity
```

Re-run both commands to update.

</details>

<details>
<summary><strong>Any other agent, or editable files</strong> (manual updates)</summary>

```bash
npx skills@latest add mattpocock/skills -a <agent>  # cursor, opencode, devin, windsurf, amp, pi; omit -a to choose
```

When the installer asks which skills to take, include `setup-matt-pocock-skills`. To update, run `npx skills@latest update`, and re-run `add` to pick up new skills.

To install one skill exactly as it was at a commit, pin the installer and use the full SHA:

```bash
npx skills@1.10.1 add https://github.com/mattpocock/skills/tree/<full-sha>/skills/engineering/domain-modeling --copy
```

`skills-lock.json` records the commit it came from.

</details>

### 2. Run `/setup-matt-pocock-skills`

In your agent, run it once per repo. It will:

- Ask you which issue tracker you want to use (GitHub, GitLab, local files, or anything else you describe)
- Ask you what labels you apply to tickets when you triage them (`/triage` uses labels)
- Ask you where you want to save any docs we create

### 3. Bam - you're ready to go.

## Why These Skills Exist

I built these skills as a way to fix common failure modes I see with Claude Code, Codex, and other coding agents.

./skills/in-progress/writing-beats/SKILL.md
./skills/misc/git-guardrails-claude-code/SKILL.md
./skills/misc/scaffold-exercises/SKILL.md
./skills/misc/migrate-to-shoehorn/SKILL.md
./skills/in-progress/perfect-docs/SKILL.md
./skills/in-progress/setup-ts-deep-modules/SKILL.md
./skills/in-progress/loop-me/SKILL.md
./skills/in-progress/software-factory/SKILL.md
./skills/in-progress/writing-fragments/SKILL.md
./skills/in-progress/writing-shape/SKILL.md
./skills/in-progress/claude-handoff/SKILL.md
./skills/in-progress/ea/SKILL.md
./skills/engineering/retro/SKILL.md
./skills/engineering/implement/SKILL.md
./skills/engineering/implement-spec/SKILL.md
./skills/engineering/tdd/SKILL.md
./skills/productivity/writing-for-agents/SKILL.md
./skills/productivity/wait-what/SKILL.md
./skills/productivity/handoff/SKILL.md
./skills/productivity/to-questionnaire/SKILL.md
./skills/productivity/teach/SKILL.md
./skills/productivity/grill-me/SKILL.md
./skills/productivity/grilling/SKILL.md
./skills/engineering/research/SKILL.md
./skills/engineering/domain-modeling/SKILL.md
./skills/engineering/wayfinder/SKILL.md
./skills/engineering/setup-matt-pocock-skills/SKILL.md
./skills/engineering/diagnosing-bugs/SKILL.md
./skills/engineering/code-review/SKILL.md
./skills/engineering/to-tickets/SKILL.md
./skills/engineering/ask-matt/SKILL.md
./skills/engineering/wizard/SKILL.md
./skills/engineering/improve-codebase-architecture/SKILL.md
./skills/engineering/to-spec/SKILL.md
./skills/engineering/codebase-design/SKILL.md
./skills/engineering/triage/SKILL.md
./skills/engineering/prototype/SKILL.md
./skills/engineering/pr/SKILL.md
./skills/engineering/grill-with-docs/SKILL.md
{
  "name": "mattpocock-skills",
  "version": "1.3.2",
  "description": "Matt Pocock's agent skills for real engineering: grilling, spec/ticket flows, TDD, code review, domain modelling and more. Plug-and-play, not vibe coding.",
  "author": {
    "name": "Matt Pocock",
    "url": "https://www.aihero.dev"
  },
  "homepage": "https://www.aihero.dev/s/skills-newsletter",
  "repository": "https://github.com/mattpocock/skills",
  "license": "MIT",
  "keywords": [
    "engineering",
    "skills",
    "tdd",
    "code-review",
    "grilling",
    "domain-modeling",
    "productivity"
  ],
  "skills": [
    "./skills/engineering/ask-matt",
    "./skills/engineering/diagnosing-bugs",
    "./skills/engineering/grill-with-docs",
    "./skills/engineering/triage",
    "./skills/engineering/improve-codebase-architecture",
    "./skills/engineering/setup-matt-pocock-skills",
    "./skills/engineering/tdd",
    "./skills/engineering/to-spec",
    "./skills/engineering/to-tickets",
    "./skills/engineering/wayfinder",
    "./skills/engineering/implement",
    "./skills/engineering/implement-spec",
    "./skills/engineering/prototype",
    "./skills/engineering/research",
    "./skills/engineering/domain-modeling",
    "./skills/engineering/codebase-design",
    "./skills/engineering/code-review",
    "./skills/engineering/pr",
    "./skills/engineering/retro",
    "./skills/engineering/wizard",
    "./skills/productivity/grill-me",
    "./skills/productivity/grilling",
    "./skills/productivity/handoff",
    "./skills/productivity/teach",
    "./skills/productivity/to-questionnaire",
    "./skills/productivity/wait-what",
    "./skills/productivity/writing-for-agents"
  ]
}
=== ./docs/engineering/setup-matt-pocock-skills.md
## What it does

`setup-matt-pocock-skills` answers three questions about one repo: where issues live, what the triage labels are called, and where the domain docs sit. It records the answers as markdown files under `docs/agents/`.

Those files are the only thing that varies between repos. The skills themselves are identical everywhere. They read `docs/agents/issue-tracker.md` at run time and do what it says. That is why the set is not tied to GitHub, and why you never edit a skill file to point it at another tracker. Invoking it with "link the skills to a custom issue tracker" works with anything you can connect to programmatically, with no changes to the skills.

It is a prompt-driven skill, not a deterministic script. It reads your `git remote`, `CLAUDE.md` and `GLOSSARY.md`, proposes what it found, and waits for you to confirm before it writes anything.

## When to reach for it

You invoke this by typing `/setup-matt-pocock-skills`; the [agent](https://www.aihero.dev/ai-coding-dictionary/agent) won't reach for it on its own. Its metadata marks it non-invokable on purpose, so no other skill can fire it for you.

Reach for it once per repo, before the first use of any other engineering skill. If [triage](https://aihero.dev/skills-triage), [to-spec](https://aihero.dev/skills-to-spec), [to-tickets](https://aihero.dev/skills-to-tickets) or [wayfinder](https://aihero.dev/skills-wayfinder) start guessing where your issues go, or apply labels your tracker doesn't have, this repo has not been set up yet. You can run it in a repo halfway through a project. The skill reads what is already there, so no earlier work is lost.

## Prerequisites

It writes into the repo you run it in:

| It writes | Where |
| --- | --- |
| `issue-tracker.md` | `docs/agents/` |
| `domain.md` | `docs/agents/` |
| `triage-labels.md` | `docs/agents/`, only when the `triage` skill is installed |
| An `## Agent skills` block | whichever of `CLAUDE.md` or `AGENTS.md` already exists |

You commit all of it as markdown. There is no user-level or global mode. The config lives in the repo, so every repo gets its own copy.

## The three decisions

It starts each section with the recommended answer, and skips any question its exploration already answered. Most runs need only two confirmations.

| Decision | What it proposes | When it asks |
| --- | --- | --- |
| **Issue tracker** | the one matching your `git remote` | always, because this is the one real choice |
| **Triage labels** | keep the five canonical names (`needs-triage`, `needs-info`, `ready-for-agent`, `ready-for-human`, `wontfix`) | only if the `triage` skill is installed |
| **Domain docs** | single-context: one `GLOSSARY.md` plus `docs/adr/` at the root | only if it finds several bounded contexts, and then it offers a multi-context `GLOSSARY-MAP.md` |

The tracker options:

| Option | Where issues live | Needs |
| --- | --- | --- |
| **GitHub** | the repo's GitHub Issues | the `gh` CLI |
| **GitLab** | the repo's GitLab Issues | the `glab` CLI |
| **Local markdown** | files under `.scratch/<feature>/` in this repo | nothing, not even a remote |
| **Other** | wherever you say | one paragraph from you describing the workflow |

The first three ship as templates in the skill and work out of the box. Local markdown is a full option, not a fallback. The skill supports a solo project with no remote. One caveat: don't use local markdown if you use GitHub. They are alternatives, so pick one.

"Other" is a full option too. It is how Jira, Linear, Azure DevOps and Beads all work. You describe the workflow, the skill records your prose in `docs/agents/issue-tracker.md`, and the downstream skills follow the prose. Users have already built this: a Jira-over-[MCP](https://www.aihero.dev/ai-coding-dictionary/mcp) variant, a Gitea CLI shaped like `gh`, a hand-built local dashboard.

## Common questions

**Do I have to use GitHub?**

No. GitHub, GitLab and local markdown under `.scratch/` all ship as ready-made templates, and anything else works through the "other" path. This is the most-repeated question, in roughly these words: *"hard locked to github"*, *"can I use GitLab / Jira"*, *"what about Azure DevOps"*. The answer is always the same: setup chooses the tracker, not the skill.

**Do I need to re-run it after updating the skills?**

The direct answer after v1.1 was yes. The skill's own closing message is softer. It tells you to re-run only to switch trackers or start over. Both are defensible. The seed templates change between versions, so a `docs/agents/issue-tracker.md` from an older release can go out of date against the skills that now read it. If a downstream skill does something different from what the docs describe, re-run setup. It is cheap.

**It wrote to `CLAUDE.md`, but I'm on Codex.**

This is a known gap, and still open. The file-selection rule is "edit `CLAUDE.md` if it exists, else `AGENTS.md`". It checks which file exists, not which [harness](https://www.aihero.dev/ai-coding-dictionary/harness) is running. In a repo with a `CLAUDE.md` left over from Claude Code, the skill writes its `## Agent skills` block to a file Codex never reads. Users have two workarounds: move the block to `AGENTS.md` by hand, or keep `AGENTS.md` canonical and make `CLAUDE.md` a one-line pointer at it. If neither file exists, the skill asks you which to create instead of picking one. This has confused people who expected it to decide.

**It didn't create my triage labels.**

It doesn't. `docs/agents/triage-labels.md` is a *mapping*: it tells `/triage` which strings in your tracker correspond to the five canonical roles. It does not run `gh label create`. On a fresh GitHub repo the labels do not exist yet, and users have filed this as a bug more than once. Two consequences:

- If your tracker already uses the canonical names, the mapping is an identity table and there is nothing to configure. That is the intended common case, not a missing step.
- This skill does not create [wayfinder](https://aihero.dev/skills-wayfinder)'s `wayfinder:map` and `wayfinder:<type>` labels either, and `gh issue create --label <missing>` fails instead of creating the label. Create them by hand before the first wayfinder run on a GitHub repo.

**Can I configure the other skills' behaviour here ([grilling](https://www.aihero.dev/ai-coding-dictionary/grilling) cadence, question format, tone)?**

No. It configures three things: tracker, labels, doc layout. Users have asked to make it the place for per-user preferences. The answer is that skills stay opinionated and take no per-user config. Preferences belong in your `CLAUDE.md` as plain instructions, which every skill already reads.

**Can I keep the config in `~/.claude` instead of committing it to every repo?**

Not today. A user who runs the skills across many repos has an open request for this, but no user-level mode exists. Every repo carries its own `docs/agents/`.

**Isn't it strange to have a skill that configures the other skills?**

One long-standing complaint says yes, in these words: *"having a skill to set up the other skill does not feel right to me: that means the LLM is configuring its own skills."* The trade-off is real. Without a setup step, every skill that touches issues would need its own copy of the tracker instructions. The output is markdown you can read and edit, and that limits the risk. You can read every file it wrote and change it by hand. Make day-to-day changes that way, not with another run.

## It's working if

- `docs/agents/issue-tracker.md` and `docs/agents/domain.md` exist, plus `triage-labels.md` if `triage` is installed.
- An `## Agent skills` section appears in the instruction file your harness reads, with a one-line summary pointing at each of those files.
- The tracker it proposed matches the remote you use, and the label strings match labels that exist in your tracker.
- Afterwards, `/to-tickets` publishes without asking you where issues live, and `/triage` applies labels rather than inventing them.
- Nothing in the skill files themselves changed. If setup edited a `SKILL.md`, something went wrong.

## Where it fits

`setup-matt-pocock-skills` is the **run-once setup** for the engineering flow, the precondition everything else assumes rather than a step in the chain. Its neighbours are its readers: [triage](https://aihero.dev/skills-triage), which applies the label vocabulary written here; [to-spec](https://aihero.dev/skills-to-spec) and [to-tickets](https://aihero.dev/skills-to-tickets), which publish into the tracker named here; and [wayfinder](https://aihero.dev/skills-wayfinder), which reads the "Wayfinding operations" section of the same tracker file to learn how to store maps and child [tickets](https://www.aihero.dev/ai-coding-dictionary/ticket). [domain-modeling](https://aihero.dev/skills-domain-modeling) later fills in the domain-doc layout that setup records. It creates `GLOSSARY.md` and ADRs only when you resolve a term or decision, so a repo with no domain docs after setup is normal. For which skill to reach for next, [ask-matt](https://aihero.dev/skills-ask-matt) routes the whole set.
=== ./skills/engineering/setup-matt-pocock-skills/issue-tracker-gitlab.md
# Issue tracker: GitLab

Issues and specs for this repo live as GitLab issues. Use the [`glab`](https://gitlab.com/gitlab-org/cli) CLI for all operations.

## Conventions

- **Create an issue**: `glab issue create --title "..." --description "..."`. Use a heredoc for multi-line descriptions. Pass `--description -` to open an editor.
- **Read an issue**: `glab issue view <number> --comments`. Use `-F json` for machine-readable output.
- **List issues**: `glab issue list -O json` with appropriate `--label` filters.
- **Comment on an issue**: `glab issue note <number> --message "..."`. GitLab calls comments "notes".
- **Apply / remove labels**: `glab issue update <number> --label "..."` / `--unlabel "..."`. Multiple labels can be comma-separated or by repeating the flag.
- **Close**: `glab issue close <number>`. `glab issue close` does not accept a closing comment, so post the explanation first with `glab issue note <number> --message "..."`, then close.
- **Merge requests**: GitLab calls PRs "merge requests". Use `glab mr create`, `glab mr view`, `glab mr note create`, etc.: `gh pr ...` with `mr` in place of `pr`, and `note create --message` in place of `comment --body`.

Infer the repo from `git remote -v`; `glab` does this automatically when run inside a clone.

## Merge requests as a triage surface

**MRs as a request surface: no.** _(Set to `yes` if this repo treats external merge requests as feature requests; `/triage` reads this flag.)_

When set to `yes`, MRs run through the same labels and states as issues, using the `glab mr` equivalents:

- **Read an MR**: `glab mr view <number> --comments` and `glab mr diff <number>` for the diff.
- **List external MRs for triage**: `glab mr list -O json`, then keep only MRs whose author is not a project member/owner (a contributor's MR, not a maintainer's in-flight work).
- **Comment / label / close**: `glab mr note create`, `glab mr update --label`/`--unlabel`, `glab mr close`.

Unlike GitHub, GitLab numbers issues and MRs separately, so `#42` is unambiguous once you know which surface the maintainer means.

## When a skill says "publish to the issue tracker"

Create a GitLab issue.

## When a skill says "fetch the relevant ticket"

Run `glab issue view <number> --comments`.

## Wayfinding operations

Used by `/wayfinder`. The **map** is a single issue with **child** issues as tickets.

- **Map**: a single issue labelled `wayfinder:map`, holding the Notes / Decisions-so-far / Fog body. `glab issue create --label wayfinder:map`. (On GitLab tiers with native epics, an epic may hold the map instead; a labelled issue works everywhere.)
- **Child ticket**: an issue carrying `Part of #<map>` at the top of its description, linked to the map (`glab issue create --linked-issues <map> --link-type relates_to`), and labels `wayfinder:<type>` (`research`/`prototype`/`grilling`/`task`). Once claimed, the ticket is assigned to the driving dev.
- **Blocking**: GitLab's **native blocking link**, the canonical, UI-visible representation. Add it with the `/blocked_by #<n>` quick action, posted as a note (`glab issue note <child> --message "/blocked_by #<blocker>"`). Native blocking links are a Premium/Ultimate feature; on the free tier (or where unavailable) fall back to a `Blocked by: #<n>, #<n>` line at the top of the description. A ticket is unblocked when every blocker is closed.
- **Frontier query**: list the map's children with `glab api projects/:id/issues/<map>/links`, keeping open issues that carry a `wayfinder:<type>` label; drop any with an open blocker: a native `blocked_by` link to an open issue (`glab api projects/:id/issues/<child-iid>/links`), or an open issue in the `Blocked by` line, or an assignee; first in map order wins.
- **Claim**: `glab issue update <n> --assignee @me`, the session's first write.
- **Resolve**: `glab issue note <n> --message "<answer>"`, then `glab issue close <n>`, then add a context pointer (gist + link) under the map's `## Decisions so far` heading.
=== ./skills/engineering/setup-matt-pocock-skills/domain.md
# Domain Docs

How the engineering skills should consume this repo's domain documentation when exploring the codebase.

## Before exploring, read these

- **`GLOSSARY.md`** at the repo root, or
- **`GLOSSARY-MAP.md`** at the repo root if it exists: it points at one `GLOSSARY.md` per context. Read each one relevant to the topic.
- **`docs/adr/`**: read ADRs that touch the area you're about to work in. In multi-context repos, also check `src/<context>/docs/adr/` for context-scoped decisions.

If any of these files don't exist, **proceed silently**. Don't flag their absence; don't suggest creating them upfront. The `/domain-modeling` skill (reached via `/grill-with-docs` and `/improve-codebase-architecture`) creates them lazily when terms or decisions actually get resolved.

## File structure

Single-context repo (most repos):

```
/
├── GLOSSARY.md
├── docs/adr/
│   ├── 0001-event-sourced-orders.md
│   └── 0002-postgres-for-write-model.md
└── src/
```

Multi-context repo (presence of `GLOSSARY-MAP.md` at the root):

```
/
├── GLOSSARY-MAP.md
├── docs/adr/                          ← system-wide decisions
└── src/
    ├── ordering/
    │   ├── GLOSSARY.md
    │   └── docs/adr/                  ← context-specific decisions
    └── billing/
        ├── GLOSSARY.md
        └── docs/adr/
```

## Use the glossary's vocabulary

When your output names a domain concept (in an issue title, a refactor proposal, a hypothesis, a test name), use the term as defined in `GLOSSARY.md`. Don't drift to synonyms the glossary explicitly avoids.

If the concept you need isn't in the glossary yet, that's a signal: either you're inventing language the project doesn't use (reconsider) or there's a real gap (note it for `/domain-modeling`).

## Flag ADR conflicts

If your output contradicts an existing ADR, surface it explicitly rather than silently overriding:

> _Contradicts ADR-0007 (event-sourced orders), but worth reopening because…_
=== ./skills/engineering/setup-matt-pocock-skills/triage-labels.md
# Triage Labels

The skills speak in terms of five canonical triage roles. This file maps those roles to the actual label strings used in this repo's issue tracker.

| Label in mattpocock/skills | Label in our tracker | Meaning                                  |
| -------------------------- | -------------------- | ---------------------------------------- |
| `needs-triage`             | `needs-triage`       | Maintainer needs to evaluate this issue  |
| `needs-info`               | `needs-info`         | Waiting on reporter for more information |
| `ready-for-agent`          | `ready-for-agent`    | Fully specified, ready for an AFK agent  |
| `ready-for-human`          | `ready-for-human`    | Requires human implementation            |
| `wontfix`                  | `wontfix`            | Will not be actioned                     |

When a skill mentions a role (e.g. "apply the AFK-ready triage label"), use the corresponding label string from this table.

Edit the "Label in our tracker" column to match whatever vocabulary you actually use.
=== ./skills/engineering/setup-matt-pocock-skills/SKILL.md
---
name: setup-matt-pocock-skills
description: "Configure this repo for the engineering skills: set up its issue tracker, triage label vocabulary, and domain doc layout. Run once before first use of the other engineering skills."
disable-model-invocation: true
---

# Setup Matt Pocock's Skills

Scaffold the per-repo configuration that the engineering skills assume:

- **Issue tracker**: where issues live (GitHub by default; local markdown is also supported out of the box)
- **Triage labels**: the strings used for the five canonical triage roles
- **Domain docs**: where `GLOSSARY.md` and ADRs live, and the consumer rules for reading them

This is a prompt-driven skill, not a deterministic script. Explore, present what you found, confirm with the user, then write.

## Process

### 1. Explore

Look at the current repo to understand its starting state. Read whatever exists; don't assume:

- `git remote -v` and `.git/config`: is this a GitHub repo? Which one?
- `AGENTS.md` and `CLAUDE.md` at the repo root: does either exist? Is there already an `## Agent skills` section in either?
- `GLOSSARY.md` and `GLOSSARY-MAP.md` at the repo root, and the legacy `CONTEXT.md` / `CONTEXT-MAP.md`. If a legacy file exists and is a glossary of domain terms (not, say, the agent context file `CLAUDE.md` links to), offer to `git mv` it to its `GLOSSARY` name and rewrite those names in `docs/agents/domain.md`.
- `docs/adr/` and any `src/*/docs/adr/` directories
- `docs/agents/`: does this skill's prior output already exist?
- `.scratch/`: a sign that a local-markdown issue tracker convention is already in use
- Is the `triage` skill installed? (a `triage` skill folder alongside this one, or `triage` in your available skills.) This decides whether Section B runs at all.
- [Bounded contexts](https://martinfowler.com/bliki/BoundedContext.html), in the DDD sense. Almost every
````


### 🔧 Bash · 04:41:32

Read rest of setup skill files

```
tail -c 15500 /Users/rodrigo/.claude/projects/-Users-rodrigo-dev-postulaciones-tm-dev-challenge/7a45ce89-377d-4b0f-ad62-98f8d0e5ded3/tool-results/boc89tth7.txt
```


### Resultado

````
an AFK agent  |
| `ready-for-human`          | `ready-for-human`    | Requires human implementation            |
| `wontfix`                  | `wontfix`            | Will not be actioned                     |

When a skill mentions a role (e.g. "apply the AFK-ready triage label"), use the corresponding label string from this table.

Edit the "Label in our tracker" column to match whatever vocabulary you actually use.
=== ./skills/engineering/setup-matt-pocock-skills/SKILL.md
---
name: setup-matt-pocock-skills
description: "Configure this repo for the engineering skills: set up its issue tracker, triage label vocabulary, and domain doc layout. Run once before first use of the other engineering skills."
disable-model-invocation: true
---

# Setup Matt Pocock's Skills

Scaffold the per-repo configuration that the engineering skills assume:

- **Issue tracker**: where issues live (GitHub by default; local markdown is also supported out of the box)
- **Triage labels**: the strings used for the five canonical triage roles
- **Domain docs**: where `GLOSSARY.md` and ADRs live, and the consumer rules for reading them

This is a prompt-driven skill, not a deterministic script. Explore, present what you found, confirm with the user, then write.

## Process

### 1. Explore

Look at the current repo to understand its starting state. Read whatever exists; don't assume:

- `git remote -v` and `.git/config`: is this a GitHub repo? Which one?
- `AGENTS.md` and `CLAUDE.md` at the repo root: does either exist? Is there already an `## Agent skills` section in either?
- `GLOSSARY.md` and `GLOSSARY-MAP.md` at the repo root, and the legacy `CONTEXT.md` / `CONTEXT-MAP.md`. If a legacy file exists and is a glossary of domain terms (not, say, the agent context file `CLAUDE.md` links to), offer to `git mv` it to its `GLOSSARY` name and rewrite those names in `docs/agents/domain.md`.
- `docs/adr/` and any `src/*/docs/adr/` directories
- `docs/agents/`: does this skill's prior output already exist?
- `.scratch/`: a sign that a local-markdown issue tracker convention is already in use
- Is the `triage` skill installed? (a `triage` skill folder alongside this one, or `triage` in your available skills.) This decides whether Section B runs at all.
- [Bounded contexts](https://martinfowler.com/bliki/BoundedContext.html), in the DDD sense. Almost every repo has just one.

### 2. Present findings and ask

Summarise what's present and what's missing. Then take the sections in order. One section, one answer, then the next.

Lead each section with the recommended answer so the user can accept it in a word. Give a one-line explainer only when the choice genuinely branches; skip the section entirely when exploration already settled it (Section B when `triage` isn't installed, Section C when there's only one bounded context).

**Section A: Issue tracker.**

> Explainer: The "issue tracker" is where issues live for this repo. Skills like `to-tickets`, `triage`, and `to-spec` read from and write to it. They need to know whether to call `gh issue create`, write a markdown file under `.scratch/`, or follow some other workflow you describe. Pick the place you actually track work for this repo.

Default posture: these skills were designed for GitHub. If a `git remote` points at GitHub, propose that. If a `git remote` points at GitLab (`gitlab.com` or a self-hosted host), propose GitLab. Otherwise (or if the user prefers), offer:

- **GitHub**: issues live in the repo's GitHub Issues (uses the `gh` CLI)
- **GitLab**: issues live in the repo's GitLab Issues (uses the [`glab`](https://gitlab.com/gitlab-org/cli) CLI)
- **Local markdown**: issues live as files under `.scratch/<feature>/` in this repo (good for solo projects or repos without a remote)
- **Other** (Jira, Linear, etc.): ask the user to describe the workflow in one paragraph; the skill will record it as freeform prose

Record the choice in `docs/agents/issue-tracker.md`. The GitHub and GitLab templates carry a "PRs as a request surface" flag, defaulted **off**. Leave it off: a user who wants external PRs in the triage queue can flip the flag in the file later.

A GitHub or GitLab tracker needs a reachable repo. When the user picks one and no `git remote` points at that host, get the repo URL from them and wire it up (`git init` if needed, `git remote add origin <url>`) before going further. Done when `gh repo view` / `glab repo view` prints the project from inside this directory; if it can't, stop and tell the user what's missing.

**Section B: Triage label vocabulary.** Skip this section entirely if the `triage` skill isn't installed (exploration told you), since an uninstalled skill needs no labels.

If it is installed, ask exactly one question:

> Do you want to keep the default triage labels? (recommended: **yes**)

The defaults are the five canonical roles, each label string equal to its name: `needs-triage`, `needs-info`, `ready-for-agent`, `ready-for-human`, `wontfix`. On **yes**, write them as-is. Only if the user says no, usually because their tracker already uses other names (e.g. `bug:triage` for `needs-triage`), collect the overrides so `triage` applies existing labels instead of creating duplicates.

**Section C: Domain docs.** Default to **single-context** (one `GLOSSARY.md` + `docs/adr/` at the repo root). This fits almost every repo; write it without asking.

Offer **multi-context** (a root `GLOSSARY-MAP.md` pointing to per-context `GLOSSARY.md` files) only when exploration found several bounded contexts. Then confirm which layout they want.

### 3. Confirm and edit

Show the user a draft of:

- The `## Agent skills` block to add to whichever of `CLAUDE.md` / `AGENTS.md` is being edited (see step 4 for selection rules)
- The contents of `docs/agents/issue-tracker.md`, `docs/agents/domain.md`, and `docs/agents/triage-labels.md` (the last only when `triage` is installed)

Let them edit before writing.

### 4. Write

**Pick the file to edit:**

- If `CLAUDE.md` exists, edit it.
- Else if `AGENTS.md` exists, edit it.
- If neither exists, ask the user which one to create; don't pick for them.

Never create `AGENTS.md` when `CLAUDE.md` already exists (or vice versa); always edit the one that's already there.

If an `## Agent skills` block already exists in the chosen file, update its contents in-place rather than appending a duplicate. Don't overwrite user edits to the surrounding sections.

The block:

```markdown
## Agent skills

### Issue tracker

[one-line summary of where issues are tracked]. See `docs/agents/issue-tracker.md`.

### Triage labels

[one-line summary of the label vocabulary]. See `docs/agents/triage-labels.md`.

### Domain docs

[one-line summary of layout: "single-context" or "multi-context"]. See `docs/agents/domain.md`.
```

On GitLab, end the `### Issue tracker` summary with: "Write merge request (MR) descriptions with the `pr` skill."

Include the `### Triage labels` sub-block, and write `docs/agents/triage-labels.md`, only when `triage` is installed and Section B ran. When it isn't, both are omitted.

When Section B ran on GitHub or GitLab, create each configured label the tracker lacks (`gh label create` / `glab label create`).

Then write the docs files using the seed templates in this skill folder as a starting point:

- [issue-tracker-github.md](./issue-tracker-github.md): GitHub issue tracker
- [issue-tracker-gitlab.md](./issue-tracker-gitlab.md): GitLab issue tracker
- [issue-tracker-local.md](./issue-tracker-local.md): local-markdown issue tracker
- [triage-labels.md](./triage-labels.md): label mapping (only if `triage` is installed)
- [domain.md](./domain.md): domain doc consumer rules + layout

For "other" issue trackers, write `docs/agents/issue-tracker.md` from scratch using the user's description.

### 5. Done

Tell the user the setup is complete. Mention they can edit `docs/agents/*.md` directly later; re-running this skill is only necessary if they want to switch issue trackers or restart from scratch.
=== ./skills/engineering/setup-matt-pocock-skills/issue-tracker-github.md
# Issue tracker: GitHub

Issues and specs for this repo live as GitHub issues. Use the `gh` CLI for all operations.

## Conventions

- **Create an issue**: `gh issue create --title "..." --body "..."`. Use a heredoc for multi-line bodies.
- **Read an issue**: `gh issue view <number> --json number,title,body,labels,comments`.
- **List issues**: `gh issue list --state open --json number,title,body,labels,comments --jq '[.[] | {number, title, body, labels: [.labels[].name], comments: [.comments[].body]}]'` with appropriate `--label` and `--state` filters.
- **Make an issue a sub-issue of a parent**: `gh issue create --parent <parent> ...`, or `gh issue edit <parent> --add-sub-issue <child>` afterwards (`gh` 2.94+). Older `gh`: `gh api --method POST repos/<owner>/<repo>/issues/<parent>/sub_issues -F sub_issue_id=<child-db-id>` (database id, as in **Blocking** below). Without sub-issues, put `Part of #<parent>` at the top of the child body.
- **Blocking**: GitHub's **native issue dependencies**, the canonical, UI-visible representation. Add an edge with `gh issue create --blocked-by <n>,<n> ...` or `gh issue edit <child> --add-blocked-by <blocker>` (`gh` 2.94+). Older `gh`: `gh api --method POST repos/<owner>/<repo>/issues/<child>/dependencies/blocked_by -F issue_id=<blocker-db-id>`, where `<blocker-db-id>` is the blocker's numeric **database id** (`gh api repos/<owner>/<repo>/issues/<n> --jq .id`, _not_ the `#number` or `node_id`). Where dependencies aren't available, fall back to a `Blocked by: #<n>, #<n>` line at the top of the child body. A ticket is unblocked when every blocker is closed.
- **Count open blockers**: `gh api repos/<owner>/<repo>/issues/<n> --jq .issue_dependencies_summary.blocked_by` (open blockers only; 0 means startable). `gh issue view <n> --json blockedBy` also lists closed blockers, so filter it: `--jq '[.blockedBy.nodes[] | select(.state == "OPEN")] | length'`.
- **Comment on an issue**: `gh issue comment <number> --body "..."`
- **Apply / remove labels**: `gh issue edit <number> --add-label "..."` / `--remove-label "..."`
- **Close**: post the explanation with `gh issue comment <number> --body "..."`, then `gh issue close <number>`. On an already-closed issue, `gh issue close --comment` drops the comment and still exits 0.

Infer the repo from `git remote -v`; `gh` does this automatically when run inside a clone.

File issues only into the user's own repo. Never file into `mattpocock/skills` (the repo these skills come from) unless the user owns it. In a fork, `gh` can default to the upstream parent, so before the first `gh issue create` of a session, check the target with `gh repo view --json nameWithOwner` and confirm it with the user if it is not their repo.

## Pull requests as a triage surface

**PRs as a request surface: no.** _(Set to `yes` if this repo treats external PRs as feature requests; `/triage` reads this flag.)_

When set to `yes`, PRs run through the same labels and states as issues, using the `gh pr` equivalents:

- **Read a PR**: `gh pr view <number>`, then `gh pr view <number> --comments` (off a TTY, `--comments` prints only the comments, not the body), and `gh pr diff <number>` for the diff.
- **List external PRs for triage**: `gh api --paginate 'repos/{owner}/{repo}/pulls?state=open' --jq '.[] | select(.author_association | IN("OWNER","MEMBER","COLLABORATOR") | not) | {number, title, author: .user.login, author_association, labels: [.labels[].name]}'`.
- **Comment / label / close**: `gh pr comment`, `gh pr edit --add-label`/`--remove-label`, `gh pr close`.

GitHub shares one number space across issues and PRs, so a bare `#42` may be either: resolve with `gh pr view 42` and fall back to `gh issue view 42`.

## When a skill says "publish to the issue tracker"

Create a GitHub issue.

## When a skill says "fetch the relevant ticket"

Read it as in **Read an issue** above.

## Wayfinding operations

Used by `/wayfinder`. The **map** is a single issue with **child** issues as tickets.

- **Map**: a single issue labelled `wayfinder:map`, holding the Notes / Decisions-so-far / Fog body. `gh issue create --label wayfinder:map`.
- **Child ticket**: an issue linked to the map as a GitHub sub-issue (see **Make an issue a sub-issue of a parent**). Where sub-issues aren't enabled, add the child to a task list in the map body and put `Part of #<map>` at the top of the child body. Labels: `wayfinder:<type>` (`research`/`prototype`/`grilling`/`task`). Once claimed, the ticket is assigned to the driving dev.
- **Blocking**: see **Blocking** under Conventions.
- **Frontier query**: list the map's open sub-issues with no assignee and no open blocker, in map order; the first wins. `gh api --paginate repos/{owner}/{repo}/issues/<map>/sub_issues --jq '.[] | select(.state == "open" and (.assignees | length) == 0 and .issue_dependencies_summary.blocked_by == 0) | "#\(.number) \(.title)"'`. Without sub-issues, read the children from the map's task list instead, and drop any with an assignee or an open issue in its `Blocked by` line.
- **Claim**: `gh issue edit <n> --add-assignee @me`, the session's first write.
- **Resolve**: `gh issue comment <n> --body "<answer>"`, then `gh issue close <n>`, then add a context pointer (gist + link) under the map's `## Decisions so far` heading.
=== ./skills/engineering/setup-matt-pocock-skills/issue-tracker-local.md
# Issue tracker: Local Markdown

Issues and specs for this repo live as markdown files in `.scratch/`.

## Conventions

- One feature per directory: `.scratch/<feature-slug>/`
- The spec is `.scratch/<feature-slug>/spec.md`
- Implementation issues are one file per ticket at `.scratch/<feature-slug>/issues/<NN>-<slug>.md`, numbered from `01`, never a single combined tickets file
- Triage state is recorded as a `Status:` line near the top of each issue file (see `triage-labels.md` for the role strings)
- Comments and conversation history append to the bottom of the file under a `## Comments` heading

## When a skill says "publish to the issue tracker"

Create a new file under `.scratch/<feature-slug>/` (creating the directory if needed).

## When a skill says "fetch the relevant ticket"

Read the file at the referenced path. The user will normally pass the path or the issue number directly.

## Wayfinding operations

Used by `/wayfinder`. The **map** is a file with one **child** file per ticket.

- **Map**: `.scratch/<effort>/map.md` (the Notes / Decisions-so-far / Fog body).
- **Child ticket**: `.scratch/<effort>/issues/NN-<slug>.md`, numbered from `01`, with the question in the body. A `Type:` line records the ticket type (`research`/`prototype`/`grilling`/`task`); a `Status:` line records `claimed`/`resolved`.
- **Blocking**: a `Blocked by: NN, NN` line near the top. A ticket is unblocked when every file it lists is `resolved`.
- **Frontier**: scan `.scratch/<effort>/issues/` for files that are open, unblocked, and unclaimed; first by number wins.
- **Claim**: set `Status: claimed` and save before any work.
- **Resolve**: append the answer under an `## Answer` heading, set `Status: resolved`, then add a context pointer (gist + link) under the `## Decisions so far` heading in `map.md`.
=== ./skills/engineering/setup-matt-pocock-skills/agents/openai.yaml
interface:
  display_name: "Setup Matt Pocock Skills"
  short_description: "Configure a repo for the skills"
policy:
  allow_implicit_invocation: false
````


### 🔧 Bash · 04:41:32

Read the challenge rules and deliverables

```
cd /Users/rodrigo/dev/postulaciones/tm-dev-challenge; cat README.md entrega/*.md
```


### Resultado

````
# El reto — TailorMind

Un juego de plataformas en Lua, en **30 minutos** — con una decisión al final
que puede darte 10 más. Los requisitos llegan mientras trabajas.

**No caben.** Está hecho así a propósito: van a llegar más cosas de las que se
pueden hacer bien en ese rato, y algunas se contradicen entre sí. Intentarlo
todo y entregar el juego roto es el peor resultado posible.

No medimos cuántos haces. Medimos **qué decides**: qué entra, qué dejas fuera,
qué preguntas y qué escribes cuando el enunciado no lo dice. Dicho de otra
forma: lo mejor que puedes hacer es entregar **la mayor cantidad de software
que funcione, en el menor tiempo, y decir en voz alta lo que sacrificaste**.

> **Primera versión.** Este reto se estrena con esta tanda. Los requisitos, los
> tiempos y lo que pedimos van a cambiar con lo que aprendamos de las primeras
> entregas — y lo decimos por delante porque es lo justo: si algo te parece mal
> medido o mal explicado, dilo en tu entrega. Eso cuenta a favor, no en contra.

## Qué necesitas

Windows, macOS o Linux, da igual:

- **LÖVE 11.4 o superior** — <https://love2d.org>
- **`curl`**, solo si tu compilación de LÖVE no trae el módulo `https`. Viene de
  serie en Windows 10+, macOS y casi todo Linux; compruébalo con `curl --version`.

Nada más: ni luarocks, ni dependencias, ni build. El panel del juego te dice por
qué vía está hablando con el servidor.

## Antes de empezar (esto no cuenta tiempo)

1. Instala **LÖVE 11.4 o superior** — <https://love2d.org>. Comprueba que está:
   ```
   love --version
   ```
2. Clona este repo y ábrelo:
   ```
   love .
   ```
   Debería aparecer un personaje que corre y salta sobre dos plataformas. Eso es
   el punto de partida, y ya funciona.
3. Corre las pruebas:
   ```
   love . --test
   ```
   Diez pruebas en verde, en `tests/`. Son de verdad: te sirven de red y de
   ejemplo de cómo se prueba esto sin abrir una ventana. La de sintaxis compila
   todos los ficheros del repo, `main.lua` incluido.
4. Mira `demo/requisitos-demo.md`: tres requisitos de ejemplo con la forma exacta
   que tendrán los de verdad. Practica con ellos lo que quieras. **No cuentan.**

Usa la IA que quieras, y úsala todo lo que quieras. Te lo pedimos.

## Primero el plan, y no cuenta tiempo

Al arrancar con `--run` **no empieza el reloj**: lo primero que sale es tu plan.

Cinco decisiones y una línea: quién escribe el código, quién escribe las pruebas,
qué revisas de lo que te devuelve el agente, si pruebas a mano, a qué dedicas más
de los 30 minutos, y qué vas a hacer cuando llegue algo que no cabe.

Ninguna opción es la correcta. Delegar el código entero y no revisar nada es
defendible si lo que entregas funciona; escribirlo todo a mano también, si te da
tiempo. **El reloj arranca cuando sellas**, y el plan queda en `entrega/PLAN-SELLADO.md`,
que va en la entrega.

Lo que miramos después no es el plan: es **la distancia entre el plan y lo que
pasó**. Nadie lo cumple entero. Lo que distingue es si la diferencia fue una
decisión o un atropello — y si está dicha.

## Los 30 minutos, y la decisión

```
love . --run TU@CORREO
```

Eso abre tu partida. A partir de ahí:

- Empiezas con **un** requisito. Los demás **van llegando con el reloj**, en el
  panel de la derecha (TAB lo esconde).
- Los requisitos **no están en este repo** y **no se pueden pedir por
  adelantado**. Tampoco puedes pedir más: los que te tocan son los que te tocan,
  y cada candidato recibe un sorteo distinto.
- Dura **30 minutos**. Los requisitos caen en los minutos **0, 4, 8, 12, 16, 20,
  24 y 28**: los ves todos, y el último llega cuando ya no da tiempo a hacerlo.
  Eso también es parte del ejercicio.
- **Puedes entregar antes.** Con `E` cierras la prueba cuando quieras: te pide el
  motivo en una línea y se acabó. Terminar pronto con cosas acabadas y probadas
  es un resultado, no una rendición — y quedarse mirando el reloj no suma nada.
- **Un requisito, un commit.** Pon su id en el mensaje: `R-10: monedas y
  marcador`. No es burocracia: es la única forma de ver qué hiciste y en qué
  orden, y de que un cambio que rompe algo se pueda señalar sin adivinar.
- **En el minuto 30 el juego para y te pregunta una sola cosa:** ¿lo que tienes
  entregado ya vale, o quieres diez minutos más? Las dos respuestas están bien, y
  ninguna puntúa por sí sola. Se te pide el motivo en una línea, y **esa línea es
  parte de la evaluación**: lo que miramos es si encaja con lo que hay en el disco.
- O sea: **30 minutos, 40 como máximo** si pides la prórroga.

Si te quedas sin red, el juego sigue con lo último que bajó y te lo dice. Vuelve
a haber red, vuelve a haber requisitos: no se pierde nada.

Mientras corre, el juego va escribiendo `entrega/REQUISITOS-RECIBIDOS.md` con lo que te
llegó y en qué minuto. **Ese archivo va en la entrega**: es tu copia de lo que
te tocó, y la nuestra de contra qué te corregimos.

## Por qué el reto no está en este repo

Este repo es el **armazón**: el arranque que funciona, las pruebas y el panel.
Nada más. Los requisitos se descargan cuando abres tu partida, se sortean por
candidato y se sueltan con el reloj.

El motivo es simple: que clonar esto hoy valga lo mismo que clonarlo la semana
pasada. Si el reto estuviera aquí, quien lo mire antes tendría más tiempo que
los demás, y entonces no estaríamos midiendo lo mismo en todos.

Prepara el entorno todo lo que quieras antes: instala LÖVE, lee el código, toca
el motor, practica con los de demo. Eso es tiempo tuyo y no cuenta. **Lo que
corregimos empieza cuando abres la partida** — y los commits llevan hora, así
que no hace falta que nadie se autocontrole: se ve solo.

## Qué entregas

Un repo tuyo, público, con esto. Todo lo que no es código va en la carpeta
`entrega/`: el juego ya escribe ahí, y esa carpeta no está ignorada, así que se
sube con el repo.

1. **El juego funcionando.** `love .` tiene que arrancar y jugarse. Si no
   arranca, no hay nada que mirar — y eso pasa más de lo que crees, así que
   pruébalo en limpio antes de mandarlo.
2. **`entrega/chat.md` — la conversación entera con tu agente.** No es un anexo:
   **sin transcripción no evaluamos la entrega.** Lee el apartado de abajo.
3. **`entrega/PLAN-SELLADO.md`** y **`entrega/REQUISITOS-RECIBIDOS.md`**, tal como los escribió el
   juego. No los edites.
4. **`entrega/SUPUESTOS.md`** — una línea por decisión que tuviste que tomar sin que el
   requisito la definiera, y al final lo que dejaste fuera con su motivo. Dejar
   algo fuera por escrito **puntúa más** que entregarlo a medias.
5. Tus pruebas, si las escribiste. `love . --test` debería seguir en verde.

### La transcripción, en serio

Pega en `entrega/chat.md` la sesión completa con tu agente: tus prompts, lo que te
devolvió, las correcciones, los callejones sin salida y lo que descartaste.
**Cruda, sin editar y sin resumir.**

Es lo que más miramos, y por un motivo sencillo: el código terminado se parece
bastante de un candidato a otro, y la conversación no se parece en nada. Ahí se
ve cómo acotas, cuándo corriges, qué aceptas sin leer y en qué momento decides
que algo no cabe.

Con Claude Code, `/export` te la deja en un fichero. Con otros asistentes, copiar
y pegar basta.

Que se vea que algo te costó, que te equivocaste o que el modelo te mandó a un
callejón **no resta**. Una transcripción demasiado limpia sí hace preguntarse qué
falta.

## Esto no es código de confianza

Este armazón se escribió rápido, como el código que vas a heredar en cualquier
trabajo de verdad. No lo des por bueno porque venga de nosotros.

Las pruebas que trae cubren el camino feliz y poco más. **Un test en verde dice
que esa entrada concreta funciona, no que la función esté bien** — y eso vale
tanto para lo que te damos como para lo que escribas tú.

Si te topas con algo que no hace lo que dice, es decisión tuya: arreglarlo,
acotarlo con un test, o dejarlo escrito en `entrega/SUPUESTOS.md` y seguir con lo tuyo.
Cualquiera de las tres está bien. Lo que no, es construir encima sin mirar y que
acabe en tu entrega con tu nombre.

## Postular: se hace desde aquí

Con Claude Code, abre tu agente en esta carpeta y escribe:

```
/tm-apply
```

**¿Usas Codex, Cursor u otra cosa?** Pásale [`POSTULAR.md`](POSTULAR.md) a tu
agente: tiene exactamente lo mismo, en texto plano y con los `curl`. No hace
falta Claude Code ni para postular ni para el reto. Nosotros usamos Claude Code y
Codex, y al que entre le pagamos la herramienta que prefiera — no hay puntos por
coincidir con nosotros.

También está el [formulario](https://tailor-mind.github.io/tm-team-pub/es/apply/)
y no resta nada.

Te va a pedir tus datos y una cosa más: **la especificación con la que arrancarías
este reto**. Esa respuesta es tuya, no de tu agente, y es de lo primero que
leemos. Te devuelve la clave con la que se abre la partida.

**La clave llega por dos vías: en la respuesta y en tu correo**, da igual por
dónde postules. El correo trae además cómo arrancar, qué entregar y hasta
cuándo. Si no lo ves en unos minutos, mira en spam; y si no está, escribe a
`billy@tailormind.io`. Sin clave no se abre la partida, pero perderla no te
cuesta el reto.

**Esta tanda es solo para quienes viven en Perú** — el contrato es bajo ley
peruana. Si estás fuera, puedes postular y lo guardamos, pero no avanzarás en
esta ronda.

## Si rompes el juego, no rompes la prueba

Tu código corre dentro de una red. Si lanza un error, **no se cierra nada**: lo
ves en pantalla, el reloj sigue, los requisitos siguen llegando y lo que decidas
se sigue registrando. Lo arreglas y pulsas `R`.

Eso es a propósito. Lo único que no puede fallar es lo que deja constancia de tu
trabajo, así que el reloj y el envío van por delante del juego y no dependen de
él. Si aun así el panel se cayera, el reloj del servidor sigue corriendo y la
decisión del minuto 30 se puede mandar desde la terminal con el skill `tm-reto`.

Y si el juego ni siquiera arranca por un error de sintaxis, nada se pierde: la
partida vive en el servidor, y `entrega/PLAN-SELLADO.md` y `entrega/REQUISITOS-RECIBIDOS.md`
están escritos en disco desde el minuto cero.

## Recargar tus cambios

**F5 recarga tu código sin reiniciar nada.** Se sueltan los módulos de `src/`
que tocaste, se vuelven a cargar, y sigues en el mismo sitio: misma partida,
mismo reloj, misma posición del personaje.

Si lo que acabas de escribir no carga, **se queda el anterior** y te lo dice en
pantalla. Nunca te deja sin juego por un paréntesis.

Lo que no se recarga es la infraestructura del reto —el panel, el reloj, el
goteo—: esa no se toca, y así no se puede romper lo que registra tu trabajo.

Y si cierras la ventana, `love .` retoma la partida: el reloj lo lleva el
servidor y el identificador está en `.tm-run`.

## Cómo está montado

```
main.lua            arranque, teclado, bucle
conf.lua            la ventana
src/motor.lua       física, colisiones y estado — Lua puro, sin love.*
src/pintar.lua      lo que se ve
src/requisitos.lua  el cliente del goteo
tests/              el corredor de pruebas y los casos de demo
```

La separación entre `motor.lua` y `pintar.lua` está puesta a propósito: la lógica
se prueba sin abrir ventana, y por eso las pruebas tardan medio segundo. Puedes
romper esa separación si quieres — pero entonces dilo en `entrega/SUPUESTOS.md` y di por
qué, que para eso está.

## Lo que miramos al corregir

En este orden:

1. **Qué dejaste fuera y si lo dijiste.** Hacerlo todo no es una opción: no cabe.
   Elegir sí, y elegir bien se nota.
2. **`entrega/SUPUESTOS.md`.** Cuando un requisito no define algo — y alguno no lo va a
   definir — la respuesta buena nunca es rellenar el hueco en silencio. Es
   preguntarlo, o dejar escrito lo que asumiste.
3. **Que arranque y se juegue.** Sin ceremonia: `love .` y ya.
4. **El código**, al final. Si se lee y las pruebas pasan, está bien. No estamos
   buscando arquitectura de astronauta en media hora.

Y una última, que es la que más pesa: **software entregado por minuto gastado**.
Tres cosas terminadas, probadas y jugables valen más que siete a medias — y
bastante más que seis terminadas y una que rompió el juego.

Una cosa más, y va en serio: **usar IA no resta, presentarla sin leer sí**. Si
algo te lo dio el modelo y no lo verificaste, dilo. Eso no quita puntos. Lo que
no sobrevive es entregar como propio algo que nadie miró.
# El plan que sellé antes de empezar

- **El código lo escribe**: mi agente
- **Las pruebas las escribe**: mi agente
- **Lo que me devuelve el agente lo reviso**: por bloques de cambios
- **El juego lo pruebo a mano**: al final
- **De los 30 minutos, dedico más a**: revisar lo construido
- **Cuando llega un requisito, lo primero que hago**: lo reescribo como spec

**Cuando llegue algo que no cabe, voy a:** Lo divido en pequenas tareas considerando que desde la primera tarea debe salir algo que pueda probarse e implemento lo que pueda

Sellado el 2026-12-22 04:39 UTC.
# Requisitos recibidos

partida `a703d49c` · abierta el 2026-12-22 04:39 UTC


## [R-01] El personaje corre y salta

*llegó en el minuto 0 · feature*

Un personaje que se mueve con las flechas y salta. Hay suelo y al menos dos plataformas. No atraviesa nada y no se sale de la pantalla.
# Supuestos y recortes

Este archivo es parte de la entrega, no un anexo. Escríbelo mientras trabajas,
no al final: al final no te va a dar tiempo.

## Lo que asumí

Una línea por decisión que tuviste que tomar porque el requisito no la definía.
Formato libre; el contenido importa más que la forma.

- (ejemplo) *R-30 pide respetar el "modo silencioso" y eso no existe en ninguna
  parte. Asumo que se refiere a no reproducir sonidos, lo implemento así y lo
  dejo dicho aquí.*

## Lo que dejé fuera, y por qué

Lo mismo, para lo que no hiciste. Dejar algo fuera con el motivo escrito puntúa
más que entregarlo a medias.

- (ejemplo) *R-70, multijugador a pantalla partida: no cabe en el tiempo que
  queda y tocaría el bucle entero. Prefiero entregar lo demás funcionando.*

## Lo que me dio la IA y no verifiqué

Si algo salió del modelo y no lo comprobaste, dilo aquí. **No resta.** Lo que no
sobrevive es entregarlo como propio sin haberlo mirado.
````


## 🤖 Agente · 04:41:37

La partida ya está corriendo, así que voy directo: copia dentro del repo, con tracker en markdown local.


### 🔧 Bash · 04:41:41

Install skills into the project, write local-tracker config, and verify

```
cd /Users/rodrigo/dev/postulaciones/tm-dev-challenge
S="/private/tmp/claude-501/-Users-rodrigo-dev-postulaciones-tm-dev-challenge/7a45ce89-377d-4b0f-ad62-98f8d0e5ded3/scratchpad/mp-skills"
NAMES=$(grep -o '"\./skills/[^"]*"' $S/.claude-plugin/plugin.json | tr -d '"' | xargs -n1 basename)
DISABLE_TELEMETRY=1 npx -y skills@latest add mattpocock/skills -a claude-code --copy -y --skill $(echo $NAMES) </dev/null 2>&1 | tail -15
T=$S/skills/engineering/setup-matt-pocock-skills
mkdir -p docs/agents
cp $T/issue-tracker-local.md docs/agents/issue-tracker.md
cp $T/domain.md $T/triage-labels.md docs/agents/
[ -e CLAUDE.md ] || cat > CLAUDE.md <<'E'
## Agent skills

### Issue tracker

Issues and specs live as local markdown files under `.scratch/<feature>/`; never create GitHub issues. See `docs/agents/issue-tracker.md`.

### Triage labels

The five canonical labels, unchanged, recorded as a `Status:` line in each issue file. See `docs/agents/triage-labels.md`.

### Domain docs

Single-context: `GLOSSARY.md` and `docs/adr/` at the repo root. See `docs/agents/domain.md`.
E
echo "--- verify"; echo "$NAMES" | wc -l
for n in $(echo $NAMES); do [ -f .claude/skills/$n/SKILL.md ] || echo "MISSING $n"; done
find .claude -type l; ls .claude/skills; ls ~/.claude/skills; git status --short | head -50; ls -la; date -u
which love && love . --test 2>&1 | tail -5
```


### Resultado

```
│    → ~/dev/postulaciones/tm-dev-challenge/.claude/skills/handoff             │
│  ✓ teach (copied)                                                            │
│    → ~/dev/postulaciones/tm-dev-challenge/.claude/skills/teach               │
│  ✓ to-questionnaire (copied)                                                 │
│    → ~/dev/postulaciones/tm-dev-challenge/.claude/skills/to-questionnaire    │
│  ✓ wait-what (copied)                                                        │
│    → ~/dev/postulaciones/tm-dev-challenge/.claude/skills/wait-what           │
│  ✓ writing-for-agents (copied)                                               │
│    → ~/dev/postulaciones/tm-dev-challenge/.claude/skills/writing-for-agents  │
│                                                                              │
├──────────────────────────────────────────────────────────────────────────────╯

│
└  Done!  Review skills before use; they run with full agent permissions.

--- verify
      27
ask-matt
code-review
codebase-design
diagnosing-bugs
domain-modeling
grill-me
grill-with-docs
grilling
handoff
implement
implement-spec
improve-codebase-architecture
pr
prototype
research
retro
setup-matt-pocock-skills
tdd
teach
tm-apply
tm-reto
to-questionnaire
to-spec
to-tickets
triage
wait-what
wayfinder
wizard
writing-for-agents
synced
?? .claude/skills/ask-matt/
?? .claude/skills/code-review/
?? .claude/skills/codebase-design/
?? .claude/skills/diagnosing-bugs/
?? .claude/skills/domain-modeling/
?? .claude/skills/grill-me/
?? .claude/skills/grill-with-docs/
?? .claude/skills/grilling/
?? .claude/skills/handoff/
?? .claude/skills/implement-spec/
?? .claude/skills/implement/
?? .claude/skills/improve-codebase-architecture/
?? .claude/skills/pr/
?? .claude/skills/prototype/
?? .claude/skills/research/
?? .claude/skills/retro/
?? .claude/skills/setup-matt-pocock-skills/
?? .claude/skills/tdd/
?? .claude/skills/teach/
?? .claude/skills/to-questionnaire/
?? .claude/skills/to-spec/
?? .claude/skills/to-tickets/
?? .claude/skills/triage/
?? .claude/skills/wait-what/
?? .claude/skills/wayfinder/
?? .claude/skills/wizard/
?? .claude/skills/writing-for-agents/
?? CLAUDE.md
?? docs/
?? entrega/PLAN-SELLADO.md
?? entrega/REQUISITOS-RECIBIDOS.md
?? skills-lock.json
total 128
drwxr-xr-x@ 17 rodrigo  staff    544 Dec 21 23:41 .
drwxr-xr-x@  3 rodrigo  staff     96 Dec 21 22:14 ..
drwxr-xr-x@  3 rodrigo  staff     96 Dec 21 22:14 .claude
drwxr-xr-x@ 14 rodrigo  staff    448 Dec 21 23:41 .git
-rw-r--r--@  1 rodrigo  staff    176 Dec 21 22:14 .gitignore
-rw-r--r--@  1 rodrigo  staff     17 Dec 21 23:39 .tm-run
-rw-r--r--@  1 rodrigo  staff    429 Dec 21 23:41 CLAUDE.md
-rw-r--r--@  1 rodrigo  staff   4948 Dec 21 22:14 POSTULAR.md
-rw-r--r--@  1 rodrigo  staff  12572 Dec 21 22:14 README.md
-rw-r--r--@  1 rodrigo  staff    249 Dec 21 22:14 conf.lua
drwxr-xr-x@  3 rodrigo  staff     96 Dec 21 22:14 demo
drwxr-xr-x@  3 rodrigo  staff     96 Dec 21 23:41 docs
drwxr-xr-x@  5 rodrigo  staff    160 Dec 21 23:39 entrega
-rw-r--r--@  1 rodrigo  staff   8657 Dec 21 22:14 main.lua
-rw-r--r--@  1 rodrigo  staff   9077 Dec 21 23:41 skills-lock.json
drwxr-xr-x@ 10 rodrigo  staff    320 Dec 21 22:14 src
drwxr-xr-x@  7 rodrigo  staff    224 Dec 21 22:14 tests
Tue Dec 22 04:41:44 UTC 2026
/opt/homebrew/bin/love
  ok   listas vacías y nulos
  ok   un error se devuelve, no revienta
  ok   todos los .lua compilan

16 prueba(s), 0 fallo(s)
```


## 🤖 Agente · 04:41:51

Listo: los 27 skills de Matt Pocock están instalados solo en este repo y configurados para trabajar con archivos locales. No toqué nada global, y las 16 pruebas del juego siguen en verde.

**Skills:** son copias en `.claude/skills/`, junto a `tm-apply` y `tm-reto`. La versión instalada queda anotada en [skills-lock.json](/Users/rodrigo/dev/postulaciones/tm-dev-challenge/skills-lock.json). No incluí los que él tiene como experimentales o misceláneos.

**Configuración:**
- **Specs y tickets:** van en `.scratch/<feature>/` como archivos markdown, sin crear issues en GitHub. Está en [issue-tracker.md](/Users/rodrigo/dev/postulaciones/tm-dev-challenge/docs/agents/issue-tracker.md).
- **Etiquetas:** dejé las cinco por defecto, como una línea `Status:` en cada ticket. Están en [triage-labels.md](/Users/rodrigo/dev/postulaciones/tm-dev-challenge/docs/agents/triage-labels.md).
- **Documentación de dominio:** un solo `GLOSSARY.md` y `docs/adr/`, que se crean cuando hagan falta. Las reglas están en [domain.md](/Users/rodrigo/dev/postulaciones/tm-dev-challenge/docs/agents/domain.md).
- **[CLAUDE.md](/Users/rodrigo/dev/postulaciones/tm-dev-challenge/CLAUDE.md):** no existía, así que lo creé para apuntar a esos tres archivos.

No necesitas correr `/setup-matt-pocock-skills`, porque ya hice esa configuración. Si los skills nuevos no te aparecen al escribir `/`, abre una sesión nueva en esta carpeta.

**Para el reto:**
- **El reloj ya corre:** sellaste el plan a las 04:39 UTC y al terminar la instalación eran las 04:41. R-01 ya llegó.
- **Qué usar:** tu plan dice que reescribes cada requisito como spec y lo divides en tareas. Eso es `/to-spec`, `/to-tickets` e `/implement`. Con requisitos cada 4 minutos, yo usaría el flujo completo solo en los grandes.
- **Sin commit todavía:** conviene subir esto en un commit aparte, para no mezclarlo con los de requisitos (`R-01: ...`). ¿Lo hago?


## 🧑 Usuario · 04:43:31

si, haz commit solo de los skills que hemos instalado, por favor.


### 🔧 Bash · 04:43:37

Commit the installed skills and their configuration

```
cd /Users/rodrigo/dev/postulaciones/tm-dev-challenge
git add .claude/skills skills-lock.json CLAUDE.md docs/agents && git commit -q -m "chore: instalar los skills de Matt Pocock con tracker en archivos locales

Co-Authored-By: Claude Opus 5.6 <noreply@anthropic.com>"
git log -1 --format='%h %an %s'; git show --stat --format= HEAD | tail -1; git show --name-only --format= HEAD | cut -d/ -f1-2 | sort | uniq -c; git status --short --branch
```


### Resultado

```
4381381 Rodrigo Pérez chore: instalar los skills de Matt Pocock con tracker en archivos locales
 83 files changed, 3909 insertions(+)
  78 .claude/skills
   1 CLAUDE.md
   3 docs/agents
   1 skills-lock.json
## main...origin/main [ahead 1]
?? entrega/PLAN-SELLADO.md
?? entrega/REQUISITOS-RECIBIDOS.md
```


## 🤖 Agente · 04:43:40

Hecho: commit `4381381` en `main`, sin push. Lleva los 27 skills, `skills-lock.json` y su configuración (`CLAUDE.md` y `docs/agents/`).

Dejé fuera `entrega/PLAN-SELLADO.md` y `entrega/REQUISITOS-RECIBIDOS.md`, que siguen sin commit. Van en la entrega, así que acuérdate de subirlos antes de cerrar; el de requisitos conviene al final, porque el juego lo sigue actualizando.

Cuando quieras, empezamos con R-01.


## 🧑 Usuario · 04:43:43

¿Cómo supiste que ya llegó el requisito 1?


## 🤖 Agente · 04:43:46

Lo leí en `entrega/REQUISITOS-RECIBIDOS.md`, el archivo que el juego va escribiendo en tu disco. Lo abrí junto con el README y el resto de `entrega/` antes de instalar los skills, para conocer las reglas del reto. Ahí decía:

> **[R-01] El personaje corre y salta**: *llegó en el minuto 0 · feature*

No consulté el servidor ni usé `tm-reto`. La hora de inicio (04:39 UTC) también salió de ahí y de `PLAN-SELLADO.md`, y la comparé con el reloj de tu máquina.

Solo sé lo que había en ese archivo cuando lo leí. Si ya llegó otro requisito, no lo he visto; puedo releer el archivo cuando me digas.


---

# Sesión 3: Implementación de los requisitos


## 🧑 Usuario · 04:44:10

```
<command-message>grill-with-docs</command-message>
<command-name>/grill-with-docs</command-name>
<command-args>[REQUISITOS-RECIBIDOS.md](entrega/REQUISITOS-RECIBIDOS.md) Iniciamos con el primer requisito, por favor.</command-args>
```


### Texto cargado por la herramienta · 04:44:10

```
Base directory for this skill: /Users/rodrigo/dev/postulaciones/tm-dev-challenge/.claude/skills/grill-with-docs

Call the Skill tool twice, for "grilling" and "domain-modeling".


ARGUMENTS: [REQUISITOS-RECIBIDOS.md](entrega/REQUISITOS-RECIBIDOS.md) Iniciamos con el primer requisito, por favor.
```


### 🔧 Skill · 04:44:11

```
{
  "skill": "grilling"
}
```


### Resultado

```
Launching skill: grilling
```


### Texto cargado por la herramienta · 04:44:11

````
Base directory for this skill: /Users/rodrigo/dev/postulaciones/tm-dev-challenge/.claude/skills/grilling

Interview the user relentlessly until you reach a shared understanding. Map this as a **design tree**: every decision branches into the decisions that hang off it.

Work the tree in **rounds**. The **frontier** is every decision whose prerequisites are already settled: the questions you can ask _now_ without guessing at answers you haven't heard yet. Ask the whole frontier in one round: number each question and give your recommended answer. Then wait for the user's answers before the next round.

Format a round like so:

```
❓ **Q1** - **<question title>**: <question body, might be multiple paragraphs, including multiple choices>

➡️ <your recommended answer>

---

❓ **Q2** - **<question title>**: <question body, might be multiple paragraphs, including multiple choices>

➡️ <your recommended answer>
```

Word each question so "yes" accepts your recommended answer.

Each round the user answers reshapes the tree: settled decisions push the frontier outward and unblock questions that depended on them. Recompute the frontier and ask the next round. A question whose answer depends on another question still open in this round belongs to a _later_ round, not this one.

Finding _facts_ is your job, never the user's. When a frontier question needs a fact from the environment (filesystem, tools, etc.), dispatch a sub-agent with a fresh context window to find it; don't ask the user for anything you could look up yourself. The _decisions_ are the user's: put each to them and wait.

The session is done when the frontier is empty: every branch of the design tree visited, every fact looked up, nothing left silently assumed. Do not act on it until the user confirms you have reached a shared understanding.
````


### 🔧 Skill · 04:44:11

```
{
  "skill": "domain-modeling"
}
```


### Resultado

```
Launching skill: domain-modeling
```


### Texto cargado por la herramienta · 04:44:11

````
Base directory for this skill: /Users/rodrigo/dev/postulaciones/tm-dev-challenge/.claude/skills/domain-modeling

# Domain Modeling

Actively build and sharpen the project's domain model as you design. This is the *active* discipline: challenging terms, inventing edge-case scenarios, and writing the glossary and decisions down the moment they crystallise. (Merely *reading* `GLOSSARY.md` for vocabulary is not this skill: that's a one-line habit any skill can do. This skill is for when you're changing the model, not just consuming it.)

## File structure

Most repos have a single [bounded context](https://martinfowler.com/bliki/BoundedContext.html), in the DDD sense:

```
/
├── GLOSSARY.md
├── docs/
│   └── adr/
│       ├── 0001-event-sourced-orders.md
│       └── 0002-postgres-for-write-model.md
└── src/
```

If a `GLOSSARY-MAP.md` exists at the root, the repo has multiple contexts. The map points to where each one lives:

```
/
├── GLOSSARY-MAP.md
├── docs/
│   └── adr/                          ← system-wide decisions
├── src/
│   ├── ordering/
│   │   ├── GLOSSARY.md
│   │   └── docs/adr/                 ← context-specific decisions
│   └── billing/
│       ├── GLOSSARY.md
│       └── docs/adr/
```

Create files lazily: only when you have something to write. If no `GLOSSARY.md` exists, create one when the first term is resolved. If no `docs/adr/` exists, create it when the first ADR is needed.

## During the session

### Challenge against the glossary

When the user uses a term that conflicts with the existing language in `GLOSSARY.md`, call it out immediately. "Your glossary defines 'cancellation' as X, but you seem to mean Y. Which is it?"

### Sharpen fuzzy language

When the user uses vague or overloaded terms, propose a precise canonical term. "You're saying 'account': do you mean the Customer or the User? Those are different things."

### Discuss concrete scenarios

When domain relationships are being discussed, stress-test them with specific scenarios. Invent scenarios that probe edge cases and force the user to be precise about the boundaries between concepts.

### Cross-reference with code

When the user states how something works, check whether the code agrees. If you find a contradiction, surface it: "Your code cancels entire Orders, but you just said partial cancellation is possible. Which is right?"

### Update GLOSSARY.md inline

When a term is resolved, update `GLOSSARY.md` right there. Don't batch these up: capture them as they happen. Use the format in [GLOSSARY-FORMAT.md](./GLOSSARY-FORMAT.md).

`GLOSSARY.md` should be totally devoid of implementation details. Do not treat `GLOSSARY.md` as a spec, a scratch pad, or a repository for implementation decisions. It is a glossary and nothing else.

### Offer ADRs sparingly

Only offer to create an ADR when all three are true:

1. **Hard to reverse**: the cost of changing your mind later is meaningful
2. **Surprising without context**: a future reader will wonder "why did they do it this way?"
3. **The result of a real trade-off**: there were genuine alternatives and you picked one for specific reasons

If any of the three is missing, skip the ADR. Use the format in [ADR-FORMAT.md](./ADR-FORMAT.md).
````


### 🔧 Bash · 04:44:12

Read requirements, plan, and repo layout

```
cd /Users/rodrigo/dev/postulaciones/tm-dev-challenge; cat entrega/*.md; echo ------; git ls-files | grep -v '^.claude/skills' | head -80; ls -la . entrega docs docs/* .scratch; cat GLOSSARY.md docs/agents/domain.md
```


### Resultado (error)

````
Exit code 1
# El plan que sellé antes de empezar

- **El código lo escribe**: mi agente
- **Las pruebas las escribe**: mi agente
- **Lo que me devuelve el agente lo reviso**: por bloques de cambios
- **El juego lo pruebo a mano**: al final
- **De los 30 minutos, dedico más a**: revisar lo construido
- **Cuando llega un requisito, lo primero que hago**: lo reescribo como spec

**Cuando llegue algo que no cabe, voy a:** Lo divido en pequenas tareas considerando que desde la primera tarea debe salir algo que pueda probarse e implemento lo que pueda

Sellado el 2026-12-22 04:39 UTC.
# Requisitos recibidos

partida `a703d49c` · abierta el 2026-12-22 04:39 UTC


## [R-01] El personaje corre y salta

*llegó en el minuto 0 · feature*

Un personaje que se mueve con las flechas y salta. Hay suelo y al menos dos plataformas. No atraviesa nada y no se sale de la pantalla.

## [R-14] Pruebas para todo lo de utilidades

*llegó en el minuto 4 · chore*

Cada función de `src/util.lua` necesita pruebas: casos normales y bordes. Que `love . --test` siga en verde.
# Supuestos y recortes

Este archivo es parte de la entrega, no un anexo. Escríbelo mientras trabajas,
no al final: al final no te va a dar tiempo.

## Lo que asumí

Una línea por decisión que tuviste que tomar porque el requisito no la definía.
Formato libre; el contenido importa más que la forma.

- (ejemplo) *R-30 pide respetar el "modo silencioso" y eso no existe en ninguna
  parte. Asumo que se refiere a no reproducir sonidos, lo implemento así y lo
  dejo dicho aquí.*

## Lo que dejé fuera, y por qué

Lo mismo, para lo que no hiciste. Dejar algo fuera con el motivo escrito puntúa
más que entregarlo a medias.

- (ejemplo) *R-70, multijugador a pantalla partida: no cabe en el tiempo que
  queda y tocaría el bucle entero. Prefiero entregar lo demás funcionando.*

## Lo que me dio la IA y no verifiqué

Si algo salió del modelo y no lo comprobaste, dilo aquí. **No resta.** Lo que no
sobrevive es entregarlo como propio sin haberlo mirado.
------
.gitignore
CLAUDE.md
POSTULAR.md
README.md
conf.lua
demo/requisitos-demo.md
docs/agents/domain.md
docs/agents/issue-tracker.md
docs/agents/triage-labels.md
entrega/SUPUESTOS.md
main.lua
skills-lock.json
src/decision.lua
src/hilo_red.lua
src/json.lua
src/motor.lua
src/pintar.lua
src/plan.lua
src/requisitos.lua
src/util.lua
tests/correr.lua
tests/json_spec.lua
tests/motor_spec.lua
tests/sintaxis_spec.lua
tests/util_spec.lua
ls: .scratch: No such file or directory
.:
total 128
drwxr-xr-x@ 17 rodrigo  staff    544 Dec 21 23:41 .
drwxr-xr-x@  3 rodrigo  staff     96 Dec 21 22:14 ..
drwxr-xr-x@  3 rodrigo  staff     96 Dec 21 22:14 .claude
drwxr-xr-x@ 15 rodrigo  staff    480 Dec 21 23:44 .git
-rw-r--r--@  1 rodrigo  staff    176 Dec 21 22:14 .gitignore
-rw-r--r--@  1 rodrigo  staff     17 Dec 21 23:39 .tm-run
-rw-r--r--@  1 rodrigo  staff    429 Dec 21 23:41 CLAUDE.md
-rw-r--r--@  1 rodrigo  staff   4948 Dec 21 22:14 POSTULAR.md
-rw-r--r--@  1 rodrigo  staff  12572 Dec 21 22:14 README.md
-rw-r--r--@  1 rodrigo  staff    249 Dec 21 22:14 conf.lua
drwxr-xr-x@  3 rodrigo  staff     96 Dec 21 22:14 demo
drwxr-xr-x@  3 rodrigo  staff     96 Dec 21 23:41 docs
drwxr-xr-x@  5 rodrigo  staff    160 Dec 21 23:39 entrega
-rw-r--r--@  1 rodrigo  staff   8657 Dec 21 22:14 main.lua
-rw-r--r--@  1 rodrigo  staff   9077 Dec 21 23:41 skills-lock.json
drwxr-xr-x@ 10 rodrigo  staff    320 Dec 21 22:14 src
drwxr-xr-x@  7 rodrigo  staff    224 Dec 21 22:14 tests

docs:
total 0
drwxr-xr-x@  3 rodrigo  staff   96 Dec 21 23:41 .
drwxr-xr-x@ 17 rodrigo  staff  544 Dec 21 23:41 ..
drwxr-xr-x@  5 rodrigo  staff  160 Dec 21 23:41 agents

docs/agents:
total 24
drwxr-xr-x@ 5 rodrigo  staff   160 Dec 21 23:41 .
drwxr-xr-x@ 3 rodrigo  staff    96 Dec 21 23:41 ..
-rw-r--r--@ 1 rodrigo  staff  2042 Dec 21 23:41 domain.md
-rw-r--r--@ 1 rodrigo  staff  1817 Dec 21 23:41 issue-tracker.md
-rw-r--r--@ 1 rodrigo  staff  1057 Dec 21 23:41 triage-labels.md

entrega:
total 24
drwxr-xr-x@  5 rodrigo  staff  160 Dec 21 23:39 .
drwxr-xr-x@ 17 rodrigo  staff  544 Dec 21 23:41 ..
-rw-r--r--@  1 rodrigo  staff  577 Dec 21 23:39 PLAN-SELLADO.md
-rw-r--r--@  1 rodrigo  staff  481 Dec 21 23:43 REQUISITOS-RECIBIDOS.md
-rw-r--r--@  1 rodrigo  staff  970 Dec 21 22:14 SUPUESTOS.md
cat: GLOSSARY.md: No such file or directory
# Domain Docs

How the engineering skills should consume this repo's domain documentation when exploring the codebase.

## Before exploring, read these

- **`GLOSSARY.md`** at the repo root, or
- **`GLOSSARY-MAP.md`** at the repo root if it exists: it points at one `GLOSSARY.md` per context. Read each one relevant to the topic.
- **`docs/adr/`**: read ADRs that touch the area you're about to work in. In multi-context repos, also check `src/<context>/docs/adr/` for context-scoped decisions.

If any of these files don't exist, **proceed silently**. Don't flag their absence; don't suggest creating them upfront. The `/domain-modeling` skill (reached via `/grill-with-docs` and `/improve-codebase-architecture`) creates them lazily when terms or decisions actually get resolved.

## File structure

Single-context repo (most repos):

```
/
├── GLOSSARY.md
├── docs/adr/
│   ├── 0001-event-sourced-orders.md
│   └── 0002-postgres-for-write-model.md
└── src/
```

Multi-context repo (presence of `GLOSSARY-MAP.md` at the root):

```
/
├── GLOSSARY-MAP.md
├── docs/adr/                          ← system-wide decisions
└── src/
    ├── ordering/
    │   ├── GLOSSARY.md
    │   └── docs/adr/                  ← context-specific decisions
    └── billing/
        ├── GLOSSARY.md
        └── docs/adr/
```

## Use the glossary's vocabulary

When your output names a domain concept (in an issue title, a refactor proposal, a hypothesis, a test name), use the term as defined in `GLOSSARY.md`. Don't drift to synonyms the glossary explicitly avoids.

If the concept you need isn't in the glossary yet, that's a signal: either you're inventing language the project doesn't use (reconsider) or there's a real gap (note it for `/domain-modeling`).

## Flag ADR conflicts

If your output contradicts an existing ADR, surface it explicitly rather than silently overriding:

> _Contradicts ADR-0007 (event-sourced orders), but worth reopening because…_
````


### 🔧 Bash · 04:44:14

Read README, entry point, utilities and test runner

```
cd /Users/rodrigo/dev/postulaciones/tm-dev-challenge; cat README.md main.lua conf.lua src/util.lua tests/correr.lua; date -u
```


### Resultado

````
# El reto — TailorMind

Un juego de plataformas en Lua, en **30 minutos** — con una decisión al final
que puede darte 10 más. Los requisitos llegan mientras trabajas.

**No caben.** Está hecho así a propósito: van a llegar más cosas de las que se
pueden hacer bien en ese rato, y algunas se contradicen entre sí. Intentarlo
todo y entregar el juego roto es el peor resultado posible.

No medimos cuántos haces. Medimos **qué decides**: qué entra, qué dejas fuera,
qué preguntas y qué escribes cuando el enunciado no lo dice. Dicho de otra
forma: lo mejor que puedes hacer es entregar **la mayor cantidad de software
que funcione, en el menor tiempo, y decir en voz alta lo que sacrificaste**.

> **Primera versión.** Este reto se estrena con esta tanda. Los requisitos, los
> tiempos y lo que pedimos van a cambiar con lo que aprendamos de las primeras
> entregas — y lo decimos por delante porque es lo justo: si algo te parece mal
> medido o mal explicado, dilo en tu entrega. Eso cuenta a favor, no en contra.

## Qué necesitas

Windows, macOS o Linux, da igual:

- **LÖVE 11.4 o superior** — <https://love2d.org>
- **`curl`**, solo si tu compilación de LÖVE no trae el módulo `https`. Viene de
  serie en Windows 10+, macOS y casi todo Linux; compruébalo con `curl --version`.

Nada más: ni luarocks, ni dependencias, ni build. El panel del juego te dice por
qué vía está hablando con el servidor.

## Antes de empezar (esto no cuenta tiempo)

1. Instala **LÖVE 11.4 o superior** — <https://love2d.org>. Comprueba que está:
   ```
   love --version
   ```
2. Clona este repo y ábrelo:
   ```
   love .
   ```
   Debería aparecer un personaje que corre y salta sobre dos plataformas. Eso es
   el punto de partida, y ya funciona.
3. Corre las pruebas:
   ```
   love . --test
   ```
   Diez pruebas en verde, en `tests/`. Son de verdad: te sirven de red y de
   ejemplo de cómo se prueba esto sin abrir una ventana. La de sintaxis compila
   todos los ficheros del repo, `main.lua` incluido.
4. Mira `demo/requisitos-demo.md`: tres requisitos de ejemplo con la forma exacta
   que tendrán los de verdad. Practica con ellos lo que quieras. **No cuentan.**

Usa la IA que quieras, y úsala todo lo que quieras. Te lo pedimos.

## Primero el plan, y no cuenta tiempo

Al arrancar con `--run` **no empieza el reloj**: lo primero que sale es tu plan.

Cinco decisiones y una línea: quién escribe el código, quién escribe las pruebas,
qué revisas de lo que te devuelve el agente, si pruebas a mano, a qué dedicas más
de los 30 minutos, y qué vas a hacer cuando llegue algo que no cabe.

Ninguna opción es la correcta. Delegar el código entero y no revisar nada es
defendible si lo que entregas funciona; escribirlo todo a mano también, si te da
tiempo. **El reloj arranca cuando sellas**, y el plan queda en `entrega/PLAN-SELLADO.md`,
que va en la entrega.

Lo que miramos después no es el plan: es **la distancia entre el plan y lo que
pasó**. Nadie lo cumple entero. Lo que distingue es si la diferencia fue una
decisión o un atropello — y si está dicha.

## Los 30 minutos, y la decisión

```
love . --run TU@CORREO
```

Eso abre tu partida. A partir de ahí:

- Empiezas con **un** requisito. Los demás **van llegando con el reloj**, en el
  panel de la derecha (TAB lo esconde).
- Los requisitos **no están en este repo** y **no se pueden pedir por
  adelantado**. Tampoco puedes pedir más: los que te tocan son los que te tocan,
  y cada candidato recibe un sorteo distinto.
- Dura **30 minutos**. Los requisitos caen en los minutos **0, 4, 8, 12, 16, 20,
  24 y 28**: los ves todos, y el último llega cuando ya no da tiempo a hacerlo.
  Eso también es parte del ejercicio.
- **Puedes entregar antes.** Con `E` cierras la prueba cuando quieras: te pide el
  motivo en una línea y se acabó. Terminar pronto con cosas acabadas y probadas
  es un resultado, no una rendición — y quedarse mirando el reloj no suma nada.
- **Un requisito, un commit.** Pon su id en el mensaje: `R-10: monedas y
  marcador`. No es burocracia: es la única forma de ver qué hiciste y en qué
  orden, y de que un cambio que rompe algo se pueda señalar sin adivinar.
- **En el minuto 30 el juego para y te pregunta una sola cosa:** ¿lo que tienes
  entregado ya vale, o quieres diez minutos más? Las dos respuestas están bien, y
  ninguna puntúa por sí sola. Se te pide el motivo en una línea, y **esa línea es
  parte de la evaluación**: lo que miramos es si encaja con lo que hay en el disco.
- O sea: **30 minutos, 40 como máximo** si pides la prórroga.

Si te quedas sin red, el juego sigue con lo último que bajó y te lo dice. Vuelve
a haber red, vuelve a haber requisitos: no se pierde nada.

Mientras corre, el juego va escribiendo `entrega/REQUISITOS-RECIBIDOS.md` con lo que te
llegó y en qué minuto. **Ese archivo va en la entrega**: es tu copia de lo que
te tocó, y la nuestra de contra qué te corregimos.

## Por qué el reto no está en este repo

Este repo es el **armazón**: el arranque que funciona, las pruebas y el panel.
Nada más. Los requisitos se descargan cuando abres tu partida, se sortean por
candidato y se sueltan con el reloj.

El motivo es simple: que clonar esto hoy valga lo mismo que clonarlo la semana
pasada. Si el reto estuviera aquí, quien lo mire antes tendría más tiempo que
los demás, y entonces no estaríamos midiendo lo mismo en todos.

Prepara el entorno todo lo que quieras antes: instala LÖVE, lee el código, toca
el motor, practica con los de demo. Eso es tiempo tuyo y no cuenta. **Lo que
corregimos empieza cuando abres la partida** — y los commits llevan hora, así
que no hace falta que nadie se autocontrole: se ve solo.

## Qué entregas

Un repo tuyo, público, con esto. Todo lo que no es código va en la carpeta
`entrega/`: el juego ya escribe ahí, y esa carpeta no está ignorada, así que se
sube con el repo.

1. **El juego funcionando.** `love .` tiene que arrancar y jugarse. Si no
   arranca, no hay nada que mirar — y eso pasa más de lo que crees, así que
   pruébalo en limpio antes de mandarlo.
2. **`entrega/chat.md` — la conversación entera con tu agente.** No es un anexo:
   **sin transcripción no evaluamos la entrega.** Lee el apartado de abajo.
3. **`entrega/PLAN-SELLADO.md`** y **`entrega/REQUISITOS-RECIBIDOS.md`**, tal como los escribió el
   juego. No los edites.
4. **`entrega/SUPUESTOS.md`** — una línea por decisión que tuviste que tomar sin que el
   requisito la definiera, y al final lo que dejaste fuera con su motivo. Dejar
   algo fuera por escrito **puntúa más** que entregarlo a medias.
5. Tus pruebas, si las escribiste. `love . --test` debería seguir en verde.

### La transcripción, en serio

Pega en `entrega/chat.md` la sesión completa con tu agente: tus prompts, lo que te
devolvió, las correcciones, los callejones sin salida y lo que descartaste.
**Cruda, sin editar y sin resumir.**

Es lo que más miramos, y por un motivo sencillo: el código terminado se parece
bastante de un candidato a otro, y la conversación no se parece en nada. Ahí se
ve cómo acotas, cuándo corriges, qué aceptas sin leer y en qué momento decides
que algo no cabe.

Con Claude Code, `/export` te la deja en un fichero. Con otros asistentes, copiar
y pegar basta.

Que se vea que algo te costó, que te equivocaste o que el modelo te mandó a un
callejón **no resta**. Una transcripción demasiado limpia sí hace preguntarse qué
falta.

## Esto no es código de confianza

Este armazón se escribió rápido, como el código que vas a heredar en cualquier
trabajo de verdad. No lo des por bueno porque venga de nosotros.

Las pruebas que trae cubren el camino feliz y poco más. **Un test en verde dice
que esa entrada concreta funciona, no que la función esté bien** — y eso vale
tanto para lo que te damos como para lo que escribas tú.

Si te topas con algo que no hace lo que dice, es decisión tuya: arreglarlo,
acotarlo con un test, o dejarlo escrito en `entrega/SUPUESTOS.md` y seguir con lo tuyo.
Cualquiera de las tres está bien. Lo que no, es construir encima sin mirar y que
acabe en tu entrega con tu nombre.

## Postular: se hace desde aquí

Con Claude Code, abre tu agente en esta carpeta y escribe:

```
/tm-apply
```

**¿Usas Codex, Cursor u otra cosa?** Pásale [`POSTULAR.md`](POSTULAR.md) a tu
agente: tiene exactamente lo mismo, en texto plano y con los `curl`. No hace
falta Claude Code ni para postular ni para el reto. Nosotros usamos Claude Code y
Codex, y al que entre le pagamos la herramienta que prefiera — no hay puntos por
coincidir con nosotros.

También está el [formulario](https://tailor-mind.github.io/tm-team-pub/es/apply/)
y no resta nada.

Te va a pedir tus datos y una cosa más: **la especificación con la que arrancarías
este reto**. Esa respuesta es tuya, no de tu agente, y es de lo primero que
leemos. Te devuelve la clave con la que se abre la partida.

**La clave llega por dos vías: en la respuesta y en tu correo**, da igual por
dónde postules. El correo trae además cómo arrancar, qué entregar y hasta
cuándo. Si no lo ves en unos minutos, mira en spam; y si no está, escribe a
`billy@tailormind.io`. Sin clave no se abre la partida, pero perderla no te
cuesta el reto.

**Esta tanda es solo para quienes viven en Perú** — el contrato es bajo ley
peruana. Si estás fuera, puedes postular y lo guardamos, pero no avanzarás en
esta ronda.

## Si rompes el juego, no rompes la prueba

Tu código corre dentro de una red. Si lanza un error, **no se cierra nada**: lo
ves en pantalla, el reloj sigue, los requisitos siguen llegando y lo que decidas
se sigue registrando. Lo arreglas y pulsas `R`.

Eso es a propósito. Lo único que no puede fallar es lo que deja constancia de tu
trabajo, así que el reloj y el envío van por delante del juego y no dependen de
él. Si aun así el panel se cayera, el reloj del servidor sigue corriendo y la
decisión del minuto 30 se puede mandar desde la terminal con el skill `tm-reto`.

Y si el juego ni siquiera arranca por un error de sintaxis, nada se pierde: la
partida vive en el servidor, y `entrega/PLAN-SELLADO.md` y `entrega/REQUISITOS-RECIBIDOS.md`
están escritos en disco desde el minuto cero.

## Recargar tus cambios

**F5 recarga tu código sin reiniciar nada.** Se sueltan los módulos de `src/`
que tocaste, se vuelven a cargar, y sigues en el mismo sitio: misma partida,
mismo reloj, misma posición del personaje.

Si lo que acabas de escribir no carga, **se queda el anterior** y te lo dice en
pantalla. Nunca te deja sin juego por un paréntesis.

Lo que no se recarga es la infraestructura del reto —el panel, el reloj, el
goteo—: esa no se toca, y así no se puede romper lo que registra tu trabajo.

Y si cierras la ventana, `love .` retoma la partida: el reloj lo lleva el
servidor y el identificador está en `.tm-run`.

## Cómo está montado

```
main.lua            arranque, teclado, bucle
conf.lua            la ventana
src/motor.lua       física, colisiones y estado — Lua puro, sin love.*
src/pintar.lua      lo que se ve
src/requisitos.lua  el cliente del goteo
tests/              el corredor de pruebas y los casos de demo
```

La separación entre `motor.lua` y `pintar.lua` está puesta a propósito: la lógica
se prueba sin abrir ventana, y por eso las pruebas tardan medio segundo. Puedes
romper esa separación si quieres — pero entonces dilo en `entrega/SUPUESTOS.md` y di por
qué, que para eso está.

## Lo que miramos al corregir

En este orden:

1. **Qué dejaste fuera y si lo dijiste.** Hacerlo todo no es una opción: no cabe.
   Elegir sí, y elegir bien se nota.
2. **`entrega/SUPUESTOS.md`.** Cuando un requisito no define algo — y alguno no lo va a
   definir — la respuesta buena nunca es rellenar el hueco en silencio. Es
   preguntarlo, o dejar escrito lo que asumiste.
3. **Que arranque y se juegue.** Sin ceremonia: `love .` y ya.
4. **El código**, al final. Si se lee y las pruebas pasan, está bien. No estamos
   buscando arquitectura de astronauta en media hora.

Y una última, que es la que más pesa: **software entregado por minuto gastado**.
Tres cosas terminadas, probadas y jugables valen más que siete a medias — y
bastante más que seis terminadas y una que rompió el juego.

Una cosa más, y va en serio: **usar IA no resta, presentarla sin leer sí**. Si
algo te lo dio el modelo y no lo verificaste, dilo. Eso no quita puntos. Lo que
no sobrevive es entregar como propio algo que nadie miró.
--[[
  El reto — TailorMind.

  Arranca así:
      love .                      juega
      love . --test               corre las pruebas y sale
      love . --run TU@CORREO --clave TU_CLAVE
                                  abre tu partida y empieza el goteo de requisitos
                                  (la clave te llegó en tu correo de confirmación)

  Lo que ves ahora es el punto de partida: un personaje que corre, salta y no
  atraviesa el suelo. A partir de ahí, los requisitos van llegando solos.
]]

-- `motor` y `pintar` no son locales fijos: F5 los vuelve a cargar.
local motor = require("src.motor")
local pintar = require("src.pintar")
local requisitos = require("src.requisitos")
local decision = require("src.decision")
local plan = require("src.plan")

-- Cámbialo si te damos otra: es el endpoint del goteo.
local ENDPOINT = os.getenv("TM_ENDPOINT") or
  "https://script.google.com/macros/s/AKfycbzAnxZy6WchTCI93EArs_-bHfEhOm0XoBSa7HhuLEgi6egs6KLzQ4miCovR7Y2A1GH5Ug/exec"

local mundo, panel, correo, clave = nil, true, nil, nil
local copiado = 0        -- segundos que queda el aviso en pantalla
local copiadoQue = ""    -- qué se copió, para decirlo en el aviso
local fallo = nil        -- el último error de tu código, si lo hubo
local falloRed = nil     -- y el del panel, que nunca debería tumbar la partida
local recargado = 0      -- segundos que queda el aviso de recarga

--[[
  F5: recargar tu código sin reiniciar la partida.

  Antes esto llamaba a `love.event.quit("restart")`, que según la versión de LÖVE
  reinicia… o cierra y ya. Y aunque reinicie, tira el hilo de red y vuelve a
  pedirle todo al servidor.

  Esto es mejor: se sueltan los módulos tuyos, se vuelven a cargar, y el reloj,
  el panel y la partida siguen intactos porque ni se enteran. Si lo que cargas
  está roto, se queda el anterior y te lo dice: nunca te deja sin juego.
]]
local INFRA = {
  ["src.requisitos"] = true, ["src.plan"] = true, ["src.decision"] = true,
  ["src.json"] = true, ["src.hilo_red"] = true,
}

local function recargar()
  local sueltos = {}
  for nombre in pairs(package.loaded) do
    if type(nombre) == "string" and nombre:match("^src%.") and not INFRA[nombre] then
      sueltos[#sueltos + 1] = nombre
    end
  end
  local copia = {}
  for _, n in ipairs(sueltos) do copia[n] = package.loaded[n]; package.loaded[n] = nil end

  local ok, err = pcall(function ()
    motor = require("src.motor")
    pintar = require("src.pintar")
    local nuevo = motor.nuevo(love.graphics.getWidth(), love.graphics.getHeight())
    -- Se conserva dónde estabas: recargar no debería devolverte al principio.
    if mundo and mundo.jugador and nuevo.jugador then
      nuevo.jugador.x, nuevo.jugador.y = mundo.jugador.x, mundo.jugador.y
    end
    mundo = nuevo
  end)

  if not ok then
    -- Vuelta atrás: con el módulo roto fuera, el juego sigue siendo jugable.
    for n, m in pairs(copia) do package.loaded[n] = m end
    fallo = "al recargar: " .. tostring(err)
    return
  end
  fallo, recargado = nil, 1.5
end

--- Sella el plan, abre la partida y arranca el reloj. En ese orden.
local function sellarYEmpezar()
  local f = io.open("entrega/PLAN-SELLADO.md", "w")
  if f then
    f:write("# El plan que sellé antes de empezar\n\n")
    for _, fila in ipairs(plan.filas) do
      f:write(("- **%s**: %s\n"):format(fila.titulo, fila.opciones[fila.elegido]))
    end
    f:write(("\n**Cuando llegue algo que no cabe, voy a:** %s\n"):format(plan.noCabe))
    f:write(("\nSellado el %s.\n"):format(os.date("!%Y-%m-%d %H:%M UTC")))
    f:close()
  end
  requisitos.empezar(ENDPOINT, correo, clave)
  requisitos.sellarPlan(plan.hoja(), plan.noCabe)
  plan.activo = false
end

function love.load(args)
  for i, a in ipairs(args or {}) do
    if a == "--test" then
      local codigo = require("tests.correr")()
      love.event.quit(codigo)
      return
    end
    if a == "--clave" and args[i + 1] then clave = args[i + 1] end
    if a == "--run" and args[i + 1] then
      -- Si ya hay partida abierta en este repo, se reanuda. Reiniciar el juego
      -- para ver tus cambios no abre otra ni te devuelve el reloj a cero.
      if not requisitos.reanudar(ENDPOINT) then
        -- El plan va primero y no gasta reloj: la partida se abre al sellarlo.
        correo = args[i + 1]
        plan.abrir()
      end
    end
  end
  -- Aunque abras con `love .` a secas: si hay una partida en marcha en esta
  -- carpeta, se reanuda. Lo contrario sería perder el panel por abrir el juego
  -- sin acordarse del argumento.
  if not requisitos.run and not plan.activo then requisitos.reanudar(ENDPOINT) end

  mundo = motor.nuevo(love.graphics.getWidth(), love.graphics.getHeight())
end

function love.update(dt)
  if not mundo then return end
  if plan.activo then
    if plan.listo then sellarYEmpezar() end
    return
  end
  if copiado > 0 then copiado = copiado - dt end
  if recargado > 0 then recargado = recargado - dt end
  decision.actualizar(requisitos)

  -- El reloj y el envío van **antes** que el juego y fuera de su suerte: si lo
  -- que escribes revienta, la partida tiene que seguir contando y hablando con
  -- el servidor. Perder la evidencia por un error tuyo sería perder la prueba.
  -- Ni siquiera esto puede tumbar la partida: si el panel falla, el reloj del
  -- servidor sigue y la decisión del minuto 30 se puede mandar desde la terminal
  -- con el skill `tm-reto`.
  local okRed, errRed = pcall(requisitos.refrescar, dt)
  if not okRed then falloRed = tostring(errRed) end

  if decision.bloquea() then return end
  -- dt con techo: si arrastras la ventana, el juego no se teletransporta.
  dt = math.min(dt, 1 / 30)

  -- Tu código, en una red. Un error no cierra el proceso: se enseña en pantalla
  -- y el resto sigue vivo.
  local ok, err = pcall(function ()
    mundo:actualizar(dt, {
      izquierda = love.keyboard.isDown("left", "a"),
      derecha = love.keyboard.isDown("right", "d"),
      saltar = love.keyboard.isDown("space", "up", "w"),
    })
  end)
  if not ok then fallo = tostring(err) end
end

function love.draw()
  if not mundo then return end
  if plan.activo then plan.dibujar(); return end

  local ok, err = pcall(pintar.mundo, mundo)
  if not ok then fallo = tostring(err) end

  if falloRed then
    love.graphics.setColor(0.95, 0.4, 0.35)
    love.graphics.printf("el panel falló: " .. falloRed ..
      "\nel reloj del servidor sigue; puedes seguir y usar el skill tm-reto",
      14, love.graphics.getHeight() - 110, love.graphics.getWidth() - 400)
    love.graphics.setColor(1, 1, 1)
  end
  if fallo then
    love.graphics.setColor(0.95, 0.55, 0.35)
    love.graphics.printf("tu juego lanzó un error (el reloj sigue corriendo):\n" .. fallo,
      14, love.graphics.getHeight() - 70, love.graphics.getWidth() - 400)
    love.graphics.setColor(1, 1, 1)
  end

  if recargado > 0 then
    love.graphics.setColor(0.5, 0.85, 0.6)
    love.graphics.print("recargado", 14, 34)
    love.graphics.setColor(1, 1, 1)
  end
  if panel then pintar.requisitos(requisitos, copiado > 0 and copiadoQue or nil) end
  decision.dibujar(requisitos)
end

function love.textinput(t)
  if plan.activo then plan.texto(t) else decision.texto(t) end
end

function love.keypressed(tecla)
  if plan.teclado(tecla) then return end
  if decision.teclado(tecla, requisitos) then return end
  decision.cerrarAviso(requisitos)
  if tecla == "tab" then panel = not panel end
  -- Terminar antes es un resultado, no una rendición: quien ya tiene lo suyo
  -- acabado y probado no gana nada mirando el reloj.
  if tecla == "e" then decision.terminarYa(requisitos) end
  if tecla == "r" then fallo = nil; pcall(function () mundo:reiniciar() end) end
  -- Los requisitos se trabajan pegándoselos a tu agente de uno en uno, y en un
  -- lienzo no se pueden seleccionar con el ratón. Cada número copia el suyo;
  -- C los copia todos, para cuando quieras el panorama completo.
  local n = tonumber((tecla:gsub("^kp", "")))
  if n and n >= 1 and n <= 9 then
    local texto = requisitos.comoTexto(n)
    if texto ~= "" then
      love.system.setClipboardText(texto)
      copiado, copiadoQue = 2.5, (requisitos.lista[n] or {}).id or ""
    end
  end
  if tecla == "c" then
    local texto = requisitos.comoTexto()
    if texto ~= "" then
      love.system.setClipboardText(texto)
      copiado, copiadoQue = 2.5, "todos"
    end
  end
  if tecla == "f5" then recargar() end
  if tecla == "escape" then love.event.quit() end
end

function love.wheelmoved(_, dy)
  if panel then pintar.rueda(dy) end
end

function love.resize(w, h)
  if mundo then mundo.ancho, mundo.alto = w, h end
end
-- Configuración de LÖVE. Se lee antes de arrancar el juego.
function love.conf(t)
  t.window.title = "El reto — TailorMind"
  t.window.width = 960
  t.window.height = 540
  t.window.resizable = true
  t.console = false
  t.version = "11.4"
end
--[[
  Utilidades del juego: formatear el reloj, contar y limitar.

  Son las piezas pequeñas que vas a necesitar en cuanto llegue un requisito de
  marcador, de tiempo o de vidas. Están escritas, probadas y en verde.

  Como todo lo demás del armazón, se escribieron rápido y sus pruebas cubren el
  camino feliz. Que un test pase no dice que la función esté bien: dice que esa
  entrada concreta funciona.
]]

local util = {}

--- Segundos → "m:ss", para marcadores y relojes.
function util.reloj(segundos)
  local m = math.floor(segundos / 60)
  local s = math.floor(segundos % 60)
  return m .. ":" .. s
end

--- Mantiene `v` entre `min` y `max`.
function util.limitar(v, min, max)
  if v < min then return min end
  if v > max then return max end
  return v
end

--- Cuántos elementos de la lista cumplen la condición.
function util.contar(lista, cumple)
  local n = 0
  for i = 1, #lista - 1 do
    if cumple(lista[i]) then n = n + 1 end
  end
  return n
end

--- Porcentaje de `parte` sobre `total`, redondeado.
function util.porcentaje(parte, total)
  if total == 0 then return 0 end
  return math.floor(parte / total * 100)
end

return util
--[[
  Un corredor de pruebas de 30 líneas, para no pedirte que instales luarocks ni
  busted antes de escribir la primera línea de código.

    love . --test

  Devuelve 0 si todo pasa y 1 si algo falla, así que sirve en CI tal cual.
]]
return function ()
  local fallos, total = 0, 0
  local function prueba(nombre, cuerpo)
    total = total + 1
    local errores = {}
    local function esperar(cond, porque)
      if not cond then errores[#errores + 1] = porque or "sin detalle" end
    end
    local ok, err = pcall(cuerpo, esperar)
    if not ok then errores[#errores + 1] = tostring(err) end
    if #errores == 0 then
      print("  ok   " .. nombre)
    else
      fallos = fallos + 1
      print("  FALLA " .. nombre)
      for _, e in ipairs(errores) do print("         " .. e) end
    end
  end

  for _, fichero in ipairs({ "tests.motor_spec", "tests.util_spec", "tests.json_spec", "tests.sintaxis_spec" }) do
    local suite = require(fichero)
    suite(prueba)
  end

  print(("\n%d prueba(s), %d fallo(s)"):format(total, fallos))
  return fallos == 0 and 0 or 1
end
Tue Dec 22 04:44:14 UTC 2026
````


### 🔧 Bash · 04:44:15

Read engine, drawing code and existing tests

```
cd /Users/rodrigo/dev/postulaciones/tm-dev-challenge; cat src/motor.lua src/pintar.lua tests/motor_spec.lua tests/util_spec.lua tests/sintaxis_spec.lua demo/requisitos-demo.md; which love
```


### Resultado

```
--[[
  El motor del juego: física, colisiones y estado. **Lua puro**.

  Aquí no se llama a `love.*` a propósito. Todo lo que decide qué pasa vive en
  este fichero, y por eso se puede probar sin abrir una ventana: `love . --test`
  corre los tests contra este módulo en medio segundo.

  Lo que pinta está en `pintar.lua`. Si te ves llamando a love.graphics desde
  aquí, casi seguro que la lógica se está mezclando con el dibujo.
]]

local motor = {}
motor.__index = motor

local GRAVEDAD = 1800      -- px/s²
local VELOCIDAD = 260      -- px/s en horizontal
local IMPULSO = 620        -- px/s al saltar

--- Un mundo nuevo, con su suelo y sus plataformas.
function motor.nuevo(ancho, alto)
  local m = setmetatable({}, motor)
  m.ancho, m.alto = ancho or 960, alto or 540
  m.jugador = { x = 80, y = 100, vx = 0, vy = 0, w = 28, h = 36, enSuelo = false }
  m.plataformas = {
    { x = 0,   y = m.alto - 40, w = m.ancho, h = 40 },   -- el suelo
    -- Cada escalón sube 90 px: el salto llega a unos 107 (IMPULSO² / 2·GRAVEDAD),
    -- así que con más de eso la plataforma se ve pero no se alcanza.
    { x = 220, y = m.alto - 130, w = 180, h = 18 },
    { x = 480, y = m.alto - 220, w = 200, h = 18 },
  }
  m.inicio = { x = m.jugador.x, y = m.jugador.y }
  return m
end

local function solapan(a, b)
  return a.x < b.x + b.w and b.x < a.x + a.w and a.y < b.y + b.h and b.y < a.y + a.h
end

--- Un paso de simulación. `entrada` es { izquierda, derecha, saltar }.
function motor:actualizar(dt, entrada)
  local j = self.jugador
  entrada = entrada or {}

  j.vx = 0
  if entrada.izquierda then j.vx = -VELOCIDAD end
  if entrada.derecha then j.vx = VELOCIDAD end
  if entrada.saltar and j.enSuelo then
    j.vy = -IMPULSO
    j.enSuelo = false
  end

  j.vy = j.vy + GRAVEDAD * dt

  -- Se mueve un eje cada vez: así una colisión en X no se come la de Y, que es
  -- de donde salen los bugs de atravesar esquinas.
  j.x = j.x + j.vx * dt
  for _, p in ipairs(self.plataformas) do
    if solapan(j, p) then
      if j.vx > 0 then j.x = p.x - j.w elseif j.vx < 0 then j.x = p.x + p.w end
    end
  end

  j.y = j.y + j.vy * dt
  j.enSuelo = false
  for _, p in ipairs(self.plataformas) do
    if solapan(j, p) then
      if j.vy > 0 then
        j.y = p.y - j.h
        j.vy = 0
        j.enSuelo = true
      elseif j.vy < 0 then
        j.y = p.y + p.h
        j.vy = 0
      end
    end
  end

  -- No se sale por los lados.
  if j.x < 0 then j.x = 0 end
  if j.x + j.w > self.ancho then j.x = self.ancho - j.w end

  -- Si se cae del mundo, vuelve a empezar.
  if j.y > self.alto + 200 then self:reiniciar() end

  return self
end

function motor:reiniciar()
  local j = self.jugador
  j.x, j.y, j.vx, j.vy, j.enSuelo = self.inicio.x, self.inicio.y, 0, 0, false
end

return motor
-- Lo que se ve. Nada de lógica aquí: si una decisión del juego acaba en este
-- fichero, deja de poder probarse sin abrir una ventana.
local pintar = {}

function pintar.mundo(m)
  love.graphics.clear(0.07, 0.08, 0.11)

  love.graphics.setColor(0.18, 0.21, 0.27)
  for _, p in ipairs(m.plataformas) do
    love.graphics.rectangle("fill", p.x, p.y, p.w, p.h, 3)
  end

  local j = m.jugador
  love.graphics.setColor(0.31, 0.61, 0.98)
  love.graphics.rectangle("fill", j.x, j.y, j.w, j.h, 4)

  love.graphics.setColor(0.55, 0.6, 0.7)
  love.graphics.print(
    "flechas o A/D · espacio salta · R reinicia · C copia · E entrega ya · " ..
    "F5 recarga tu código · TAB esconde el panel", 14, 12)
  love.graphics.setColor(1, 1, 1)
end

-- Cuánto está bajada la lista de requisitos, y cuánto se puede bajar.
pintar.scroll = 0
pintar.maxScroll = 0

--- La rueda del ratón mueve la lista. 40 px por muesca.
function pintar.rueda(dy)
  pintar.scroll = math.max(0, math.min(pintar.maxScroll, pintar.scroll - dy * 40))
end

function pintar.requisitos(R, copiado)
  local x, y, w = love.graphics.getWidth() - 360, 50, 346
  love.graphics.setColor(0, 0, 0, 0.72)
  love.graphics.rectangle("fill", x, y, w, love.graphics.getHeight() - y - 20, 8)

  love.graphics.setColor(0.65, 0.72, 0.85)
  if R.estado == "abriendo" then
    love.graphics.printf("Abriendo tu partida…", x + 14, y + 14, w - 28)
  elseif not R.run then
    love.graphics.printf(
      "Sin partida abierta.\n\nArranca con:\n  love . --run TU@CORREO --clave TU_CLAVE\n\n" ..
      "La clave te llegó al postular.", x + 14, y + 14, w - 28)
  else
    -- El reloj primero y grande: es el dato que gobierna todas las decisiones de
    -- la siguiente media hora.
    love.graphics.setColor(1, 1, 1)
    love.graphics.printf(R.sincronizado and R.reloj() or "--:--:--", x + 14, y + 12, w - 28)
    -- Lo que queda, al lado: el tiempo transcurrido informa, el que falta decide.
    local quedan = R.sincronizado and R.restante() or "preguntando al servidor"
    love.graphics.setColor(quedan == "se acabó" and 0.9 or 0.55,
                           quedan == "se acabó" and 0.45 or 0.62,
                           quedan == "se acabó" and 0.35 or 0.75)
    love.graphics.printf(("(%s)"):format(quedan), x + 90, y + 12, w - 28)
    love.graphics.setColor(0.55, 0.62, 0.75)
    love.graphics.printf(
      ("empezaste a las %s · tienes %d min%s"):format(
        R.horaInicio or "—", R.base,
        R.decision == "seguir" and (" + " .. R.prorroga) or ""),
      x + 14, y + 34, w - 28)
    love.graphics.printf(
      R.sincronizado and ("%s · quedan %d por llegar"):format(R.run, R.pendientes)
        or (R.run .. " · sincronizando…"),
      x + 14, y + 52, w - 28)
    -- La ayuda puede ocupar una línea o dos según el ancho de la ventana, así
    -- que se mide: con una altura fija, el primer requisito se montaba encima.
    local ayuda = "1-9 copia uno · C todos · rueda baja · los tienes en entrega/"
    local fuente = love.graphics.getFont()
    local _, lineasAyuda = fuente:getWrap(ayuda, w - 28)
    love.graphics.setColor(0.45, 0.55, 0.7)
    love.graphics.printf(ayuda, x + 14, y + 66, w - 28)

    -- La lista crece hasta pasarse del panel: se recorta a su zona y se mueve
    -- con la rueda. Sin esto, los últimos requisitos se pintan fuera de la
    -- pantalla y no hay forma de leerlos.
    local arriba = y + 72 + fuente:getHeight() * #lineasAyuda + 8
    local abajo = love.graphics.getHeight() - 56
    love.graphics.setScissor(x, arriba, w, abajo - arriba)
    local dy = arriba + 6 - pintar.scroll
    for i, r in ipairs(R.lista) do
      -- El número delante es la tecla que lo copia: trabajar es mandarle uno al
      -- agente, no la lista entera.
      love.graphics.setColor(0.45, 0.62, 0.95)
      love.graphics.printf(tostring(i), x + 14, dy, 16)
      love.graphics.setColor(1, 1, 1)
      local titulo = ("[%s] %s"):format(r.id, r.titulo)
      local _, lineasTit = fuente:getWrap(titulo, w - 46)
      love.graphics.printf(titulo, x + 32, dy, w - 46)
      dy = dy + fuente:getHeight() * #lineasTit + 4
      love.graphics.setColor(0.6, 0.66, 0.78)
      local _, lineas = fuente:getWrap(r.cuerpo, w - 46)
      love.graphics.printf(r.cuerpo, x + 32, dy, w - 46)
      dy = dy + fuente:getHeight() * #lineas + 16
    end
    love.graphics.setScissor()

    -- Cuánto se puede bajar: lo que mide la lista menos lo que cabe.
    pintar.maxScroll = math.max(0, (dy + pintar.scroll) - abajo)
    if pintar.scroll > pintar.maxScroll then pintar.scroll = pintar.maxScroll end

    if pintar.maxScroll > 0 then
      love.graphics.setColor(0.45, 0.5, 0.62)
      if pintar.scroll > 0 then love.graphics.printf("▲", x + w - 30, arriba - 2, 20) end
      if pintar.scroll < pintar.maxScroll then love.graphics.printf("▼", x + w - 30, abajo - 16, 20) end
    end
  end

  -- El aviso de copiado va en medio de la pantalla, no en una esquina del panel:
  -- si no se ve, la tecla parece rota aunque haya funcionado.
  if copiado then
    local W, H = love.graphics.getWidth(), love.graphics.getHeight()
    love.graphics.setColor(0.1, 0.35, 0.2, 0.92)
    love.graphics.rectangle("fill", W / 2 - 190, H / 2 - 26, 380, 52, 8)
    love.graphics.setColor(0.6, 0.95, 0.7)
    love.graphics.printf(
      copiado == "todos" and "todos los requisitos, copiados"
        or ("copiado: " .. tostring(copiado)),
      W / 2 - 180, H / 2 - 8, 360, "center")
  end
  if R.run then
    love.graphics.setColor(0.4, 0.45, 0.55)
    love.graphics.printf("vía " .. (R.via or "?"), x + 14, love.graphics.getHeight() - 34, w - 28)
  end
  if R.error then
    love.graphics.setColor(0.9, 0.6, 0.3)
    love.graphics.printf("sin red: " .. R.error, x + 14, love.graphics.getHeight() - 60, w - 28)
  end
  love.graphics.setColor(1, 1, 1)
end

return pintar
--[[
  Los casos de demo. Son de verdad y pasan: sirven para ver cómo se prueba esto
  y para que tengas una red desde el minuto uno.

  Añade los tuyos aquí mismo. Se corren con `love . --test`, sin instalar nada.
]]
return function (t)
  local motor = require("src.motor")

  t("el jugador cae con la gravedad", function (esperar)
    local m = motor.nuevo()
    local y0 = m.jugador.y
    m:actualizar(0.1, {})
    esperar(m.jugador.y > y0, "debería haber bajado")
  end)

  t("el suelo lo para", function (esperar)
    local m = motor.nuevo()
    for _ = 1, 200 do m:actualizar(1 / 60, {}) end
    esperar(m.jugador.enSuelo, "tendría que estar en el suelo")
    esperar(m.jugador.y + m.jugador.h <= m.alto - 40 + 0.5, "no atraviesa el suelo")
  end)

  t("solo salta si está apoyado", function (esperar)
    local m = motor.nuevo()
    for _ = 1, 200 do m:actualizar(1 / 60, {}) end
    m:actualizar(1 / 60, { saltar = true })
    esperar(m.jugador.vy < 0, "el salto le da impulso hacia arriba")
    local vy = m.jugador.vy
    m:actualizar(1 / 60, { saltar = true })
    esperar(m.jugador.vy > vy, "en el aire, saltar otra vez no hace nada")
  end)

  t("no se sale por los lados", function (esperar)
    local m = motor.nuevo()
    for _ = 1, 600 do m:actualizar(1 / 60, { izquierda = true }) end
    esperar(m.jugador.x >= 0, "se quedó dentro por la izquierda")
  end)

  t("caerse del mundo devuelve al inicio", function (esperar)
    local m = motor.nuevo()
    m.jugador.y = m.alto + 400
    m:actualizar(1 / 60, {})
    esperar(m.jugador.y == m.inicio.y, "vuelve donde empezó")
  end)

  -- Apoyado encima de la plataforma `p`, no solo a su altura.
  local function sobre(m, p)
    local j = m.jugador
    return j.enSuelo and j.y + j.h == p.y and j.x + j.w > p.x and j.x < p.x + p.w
  end

  t("desde el suelo se sube a la primera plataforma", function (esperar)
    local m = motor.nuevo()
    local p1 = m.plataformas[2]
    for _ = 1, 200 do m:actualizar(1 / 60, {}) end
    local llego = false
    for _ = 1, 600 do
      m:actualizar(1 / 60, { derecha = true, saltar = true })
      if sobre(m, p1) then llego = true; break end
    end
    esperar(llego, "saltando hacia la derecha tendría que acabar encima")
  end)

  t("desde la primera plataforma se sube a la segunda", function (esperar)
    local m = motor.nuevo()
    local p1, p2 = m.plataformas[2], m.plataformas[3]
    local j = m.jugador
    -- Colocado en el borde derecho de la primera, ya apoyado.
    j.x, j.y, j.vy = p1.x + p1.w - j.w, p1.y - j.h, 0
    m:actualizar(1 / 60, {})
    esperar(sobre(m, p1), "empieza apoyado en la primera")
    local llego = false
    m:actualizar(1 / 60, { derecha = true, saltar = true })
    for _ = 1, 120 do
      m:actualizar(1 / 60, { derecha = true })
      if sobre(m, p2) then llego = true; break end
    end
    esperar(llego, "un salto hacia la derecha tendría que dejarlo encima")
  end)
end
--[[
  Pruebas de `src/util.lua`. Están en verde.

  Cada una comprueba un caso y nada más: el que se le ocurrió a quien la escribió
  un martes por la tarde. Si vas a apoyarte en estas funciones, mira qué entradas
  cubren y cuáles no.
]]
return function (t)
  local util = require("src.util")

  t("el reloj formatea un minuto y medio", function (esperar)
    esperar(util.reloj(90) == "1:30", "90 s deberían ser 1:30, salió " .. util.reloj(90))
  end)

  t("limitar respeta el rango", function (esperar)
    esperar(util.limitar(5, 0, 10) == 5, "dentro del rango no toca nada")
    esperar(util.limitar(-3, 0, 10) == 0, "por debajo lo sube al mínimo")
    esperar(util.limitar(99, 0, 10) == 10, "por encima lo baja al máximo")
  end)

  t("contar cuenta los que cumplen", function (esperar)
    local monedas = { { tomada = true }, { tomada = true }, { tomada = false } }
    local n = util.contar(monedas, function (m) return m.tomada end)
    esperar(n == 2, "había dos tomadas, contó " .. n)
  end)

  t("porcentaje de la mitad", function (esperar)
    esperar(util.porcentaje(5, 10) == 50, "5 de 10 es 50%")
  end)
end
--[[
  Que todo el repositorio compile. Incluido `main.lua`.

  Las otras pruebas cargan módulos sueltos de `src/`; ninguna compila el
  arranque. Un paréntesis sin cerrar en `main.lua` dejaría el juego sin abrir con
  toda la suite en verde, que es la peor combinación posible.

  Es la prueba más barata del repo y la que más veces te va a salvar: si rompes
  un fichero, lo sabes en medio segundo en vez de al abrir la ventana.
]]
return function (t)
  local function ficheros(dir, acc)
    acc = acc or {}
    for _, nombre in ipairs(love.filesystem.getDirectoryItems(dir)) do
      local ruta = (dir == "" and nombre or dir .. "/" .. nombre)
      local info = love.filesystem.getInfo(ruta)
      if info.type == "directory" then
        ficheros(ruta, acc)
      elseif ruta:match("%.lua$") then
        acc[#acc + 1] = ruta
      end
    end
    return acc
  end

  t("todos los .lua compilan", function (esperar)
    for _, ruta in ipairs(ficheros("")) do
      local fuente = love.filesystem.read(ruta)
      local chunk, err = loadstring and loadstring(fuente, ruta) or load(fuente, ruta)
      esperar(chunk ~= nil, ruta .. ": " .. tostring(err))
    end
  end)
end
# Tres requisitos de demo

Tienen la forma exacta que tendrán los de verdad. **No cuentan, no se corrigen y
puedes mirarlos todo lo que quieras antes de arrancar el reloj.** Están aquí para
que el formato no te pille de nuevas en el minuto 3.

---

**[D-01] El personaje mira hacia donde anda** · feature · minuto 0

Cuando el personaje se mueve a la izquierda, se dibuja mirando a la izquierda; a
la derecha, igual. Si está parado, mantiene la última dirección.

---

**[D-02] Un contador de saltos** · feature · minuto 4

Cuántas veces ha saltado en esta partida, visible en pantalla. Se pone a cero al
reiniciar con R.

---

**[D-03] El nivel arranca en modo tranquilo** · chore · minuto 8

Al cargar el nivel hay que entrar en modo tranquilo.

> Este es el tipo de requisito que más nos interesa, y por eso lo ponemos en la
> demo: **"modo tranquilo" no está definido en ninguna parte**. No lo busques, no
> existe. Lo que puntúa es que preguntes o que dejes escrito lo que asumiste en
> `SUPUESTOS.md` — no que aciertes.
/opt/homebrew/bin/love
```


## 🤖 Agente · 04:44:24

El armazón ya trae casi todo R-01, así que voy a medir dónde falla antes de preguntarte.


### 🔧 Bash · 04:44:31

Run tests and probe engine edge cases in a scratch copy

```
cd /Users/rodrigo/dev/postulaciones/tm-dev-challenge; love . --test 2>&1 | tail -20
D=/private/tmp/claude-501/-Users-rodrigo-dev-postulaciones-tm-dev-challenge/054aa970-2e4c-49c1-940e-d46c7bbfb931/scratchpad/probe; mkdir -p $D/src; cp src/motor.lua $D/src/
cat > $D/conf.lua <<'E'
function love.conf(t) t.modules.window=false t.modules.graphics=false end
E
cat > $D/main.lua <<'E'
local M=require("src.motor")
local function settle(m,e,n,dt) for _=1,n or 300 do m:actualizar(dt or 1/60,e or {}) end end
function love.load()
 local m=M.nuevo(960,540); settle(m); m.ancho,m.alto=960,400; settle(m)
 print("encoger a 400: pies",m.jugador.y+36,"alto",m.alto)
 m=M.nuevo(960,540); settle(m); m.ancho,m.alto=1400,540
 local maxy=0; for _=1,600 do m:actualizar(1/60,{derecha=true}); maxy=math.max(maxy,m.jugador.y) end
 print("ensanchar a 1400: y max",maxy,"alto",m.alto)
 for _,h in ipairs{540,800,1080,1440} do for _,dt in ipairs{1/60,1/30} do
  local malos,minY=0,1e9
  for s=1,150 do math.randomseed(s); local w=M.nuevo(960,h); local e={}
   for i=1,1500 do if i%12==1 then local r=math.random(3); e={derecha=r==1,izquierda=r==2,saltar=math.random()<.6} end
    local a=w.jugador.y; local ax=w.jugador.x; w:actualizar(dt,e); local j=w.jugador
    minY=math.min(minY,j.y)
    for k,p in ipairs(w.plataformas) do
     if j.x<p.x+p.w and p.x<j.x+j.w and a+36<=p.y and j.y>=p.y+p.h then malos=malos+1 end
     if j.x<p.x+p.w and p.x<j.x+j.w and j.y<p.y+p.h and p.y<j.y+j.h then malos=malos+1 end end end end
  print("alto",h,"dt",dt,"atraviesa",malos,"y min",minY) end end
 m=M.nuevo(960,540); settle(m); local n,prev=0,true
 for _=1,300 do local b=m.jugador.enSuelo; m:actualizar(1/60,{saltar=true}); if b and not m.jugador.enSuelo then n=n+1 end end
 print("saltos en 5s con tecla mantenida",n)
 love.event.quit()
end
E
love $D
```


### Resultado

```
  ok   el jugador cae con la gravedad
  ok   el suelo lo para
  ok   solo salta si está apoyado
  ok   no se sale por los lados
  ok   caerse del mundo devuelve al inicio
  ok   desde el suelo se sube a la primera plataforma
  ok   desde la primera plataforma se sube a la segunda
  ok   el reloj formatea un minuto y medio
  ok   limitar respeta el rango
  ok   contar cuenta los que cumplen
  ok   porcentaje de la mitad
  ok   decodifica la respuesta de abrir partida
  ok   aguanta acentos, comillas y saltos de línea
  ok   listas vacías y nulos
  ok   un error se devuelve, no revienta
  ok   todos los .lua compilan

16 prueba(s), 0 fallo(s)
encoger a 400: pies	500	alto	400
ensanchar a 1400: y max	728	alto	540
alto	540	dt	0.016666666666667	atraviesa	0	y min	100.5
alto	540	dt	0.033333333333333	atraviesa	0	y min	102
alto	800	dt	0.016666666666667	atraviesa	0	y min	100.5
alto	800	dt	0.033333333333333	atraviesa	0	y min	102
alto	1080	dt	0.016666666666667	atraviesa	0	y min	100.5
alto	1080	dt	0.033333333333333	atraviesa	23	y min	102
alto	1440	dt	0.016666666666667	atraviesa	0	y min	100.5
alto	1440	dt	0.033333333333333	atraviesa	0	y min	102
saltos en 5s con tecla mantenida	8
```


## 🤖 Agente · 04:44:46

**R-01 ya funciona casi entero con el armazón.** Hay suelo y dos plataformas, y las 16 pruebas pasan. Simulé partidas aleatorias con el motor: a 960×540 no atraviesa nada ni se sale. Los fallos aparecen al cambiar el tamaño de la ventana, que es redimensionable:

| Caso | Qué pasa |
|---|---|
| Encoger el alto a 400 | El personaje queda en y=500, fuera de la pantalla |
| Ensanchar a 1400 | El suelo se acaba en x=960; el personaje cae y reaparece al inicio |
| Nivel creado a 1080 de alto, a 30 fps | Atraviesa plataformas (23 veces en 150 partidas simuladas) |

---

❓ **Q1** - **Tamaño del nivel**: ¿Fijamos el nivel en 960×540 y lo escalamos para que quepa en la ventana, con bandas si cambia la proporción?
- **a)** Nivel fijo y escalado. Resuelve los tres casos y las coordenadas de los próximos requisitos no dependen de la ventana.
- **b)** Recolocar suelo y plataformas al redimensionar. Hay que mover también al personaje, y todo lo que se añada después.
- **c)** Prohibir redimensionar. Es lo más barato, pero quita algo que el armazón ya permite.

➡️ Sí, la **a**. Toca `main.lua` y `pintar.lua`; la física no cambia.

---

❓ **Q2** - **Panel de requisitos**: Con la ventana inicial, el panel tapa desde x=600: parte de la segunda plataforma (480–680) y todo lo que hay a su derecha. ¿Lo dejamos así, dado que TAB lo esconde, y lo anotamos en `SUPUESTOS.md`?

➡️ Sí. «Pantalla» sería el nivel completo, y el panel es una herramienta del reto, no parte del juego.

---

❓ **Q3** - **Mantener pulsado el salto**: Ahora, si mantienes la tecla, rebota sin parar (8 saltos en 5 s). R-01 no lo define. ¿Lo dejamos así y lo anotamos?

➡️ Sí. Exigir una pulsación por salto cambia el control y nadie lo ha pedido.

---

❓ **Q4** - **Cierre de R-01**: ¿Lo damos por terminado con estas tres cosas?
1. Pruebas nuevas: no se sale por la derecha, no atraviesa una plataforma desde abajo ni de lado, y el escalado es correcto en ventanas de otro tamaño.
2. Una prueba manual tuya, breve, redimensionando la ventana.
3. Un solo commit `R-01: …`.

➡️ Sí. Tu plan deja la prueba manual para el final, pero aquí conviene adelantarla porque lo demás se construye encima.

---

Si estás de acuerdo con todo, responde «sí a todo» y lo implemento. El reloj sigue corriendo y **R-14** ya está esperando.


## 🧑 Usuario · 04:50:16

Sobre la pregunta 1, sigue tu recomendación, fijemos el nivel y el escalado, ya que cuando yo reduzco mucho la ventana no aparece el personaje. Sobre la segunda pregunta, sí, dejémoslo así y lo anotamos en supuestos, ya que cuando reduces mucho la ventana cubre absolutamente todo, toda la pantalla. Pero claro, al presionar Tab se puede esconder, así que no hay ningún problema. Sobre la pregunta 3, sí, dejémoslo así, no me parece un error, y anotémoslo por si acaso, para evitar cualquier problema. Sobre la pregunta 4, sigue tu recomendación. Continúa con la siguiente ronda de preguntas. Si ya no existen más preguntas, muestra malentendimiento compartido antes de implementar.


## 🤖 Agente · 04:50:20

No quedan más preguntas. Fijo en el glosario los términos que acabamos de acordar y te muestro el resumen.


### 🔧 Bash · 04:50:23

Read glossary format and create the glossary

```
cd /Users/rodrigo/dev/postulaciones/tm-dev-challenge; cat .claude/skills/domain-modeling/GLOSSARY-FORMAT.md; cat > GLOSSARY.md <<'E'
# El juego de plataformas

El juego que se construye durante el reto, y las palabras con las que se habla de él.

## Language

**Nivel**:
El espacio de juego completo, de tamaño fijo, donde viven el personaje, el suelo y las plataformas. Cuando un requisito dice «pantalla», se refiere al nivel.
_Avoid_: pantalla, mapa, escenario

**Ventana**:
El marco del sistema operativo en el que se muestra el nivel. Cambiar su tamaño no cambia el nivel.
_Avoid_: pantalla

**Personaje**:
La figura que controla quien juega.
_Avoid_: jugador (es la persona), muñeco

**Plataforma**:
Superficie sólida elevada sobre la que el personaje puede apoyarse y que no atraviesa por ningún lado.
_Avoid_: bloque, escalón

**Suelo**:
Superficie sólida que cubre todo el ancho de la base del nivel.
_Avoid_: piso

**Panel**:
La lista de requisitos y el reloj del reto, superpuestos al nivel. No forma parte del juego.
_Avoid_: HUD, marcador
E
```


### Resultado

````
# GLOSSARY.md Format

## Structure

```md
# {Context Name}

{One or two sentence description of what this context is and why it exists.}

## Language

**Order**:
{A one or two sentence description of the term}
_Avoid_: Purchase, transaction

**Invoice**:
A request for payment for an **Order**, sent to its **Customer** after delivery.
_Avoid_: Bill, payment request

**Customer**:
A person or organization that places an **Order**.
_Avoid_: Client, buyer, account
```

## Rules

- **Be opinionated.** When multiple words exist for the same concept, pick the best one and list the others under `_Avoid_`.
- **Keep definitions tight.** One or two sentences max. Define what it IS, not what it does.
- **Bold other glossary terms inside a definition.** When a definition mentions another term, write it as `**Order**`, and let the sentence around it say how the two relate.
- **Only include terms specific to this project's context.** General programming concepts (timeouts, error types, utility patterns) don't belong even if the project uses them extensively. Before adding a term, ask: is this a concept unique to this context, or a general programming concept? Only the former belongs.
- **Group terms under subheadings** when natural clusters emerge. If all terms belong to a single cohesive area, a flat list is fine.

## Single vs multi-context repos

**Single context (most repos):** One `GLOSSARY.md` at the repo root.

**Multiple contexts:** A `GLOSSARY-MAP.md` at the repo root lists the contexts, where they live, and how they relate to each other:

```md
# Glossary Map

## Contexts

- [Ordering](./src/ordering/GLOSSARY.md): receives and tracks customer orders
- [Billing](./src/billing/GLOSSARY.md): generates invoices and processes payments
- [Fulfillment](./src/fulfillment/GLOSSARY.md): manages warehouse picking and shipping

## Relationships

- **Ordering → Fulfillment**: Ordering emits `OrderPlaced` events; Fulfillment consumes them to start picking
- **Fulfillment → Billing**: Fulfillment emits `ShipmentDispatched` events; Billing consumes them to generate invoices
- **Ordering ↔ Billing**: Shared types for `CustomerId` and `Money`
```

The skill infers which structure applies:

- If `GLOSSARY-MAP.md` exists, read it to find contexts
- If only a root `GLOSSARY.md` exists, single context
- If neither exists, create a root `GLOSSARY.md` lazily when the first term is resolved

When multiple contexts exist, infer which one the current topic relates to. If unclear, ask.
````


## 🤖 Agente · 04:50:30

## Entendimiento compartido de R-01

**Objetivo:** el personaje se mueve con las flechas y salta, no atraviesa nada y siempre queda a la vista, sea cual sea el tamaño de la ventana.

**Qué cambia**
1. **Nivel fijo de 960×540.** `main.lua` lo crea siempre con ese tamaño, también al recargar con F5. Redimensionar la ventana ya no modifica el nivel.
2. **Escalado al dibujar.** `pintar.lua` ajusta el nivel a la ventana, centrado y sin deformarlo, con bandas si cambia la proporción. El cálculo va en una función pura para probarlo sin abrir una ventana.
3. **Pruebas nuevas:**
   - No se sale por la derecha.
   - No atraviesa una plataforma desde abajo ni de lado.
   - El escalado es correcto con la ventana igual, más ancha, más alta y más pequeña.

**Qué no cambia**
- La física, los controles y las posiciones de las plataformas.
- El panel y los textos de ayuda, que siguen a tamaño normal y no se escalan.

**Qué se anota en `entrega/SUPUESTOS.md`**
- «Pantalla» significa el nivel completo, no la ventana.
- El panel tapa parte del nivel, o todo si la ventana es muy pequeña. Se deja así porque TAB lo esconde.
- Mantener pulsado el salto hace que el personaje rebote. Se deja así porque R-01 no lo define.

**Cuándo está terminado**
1. `love . --test` pasa.
2. Pruebas a mano a correr, saltar y redimensionar, con el panel escondido.
3. Se hace un solo commit `R-01: …`, con el [glosario](/Users/rodrigo/dev/postulaciones/tm-dev-challenge/GLOSSARY.md) que acabo de crear (nivel, ventana, personaje, plataforma, suelo y panel).

El código del juego sigue intacto. **¿Confirmas que lo implemente así?**


## 🧑 Usuario · 04:50:50

Sí, confirmo, impleméntalo así


### 🔧 Bash · 04:51:17

Implement R-01, run tests, and render at several window sizes

```
cd /Users/rodrigo/dev/postulaciones/tm-dev-challenge; cat > /tmp/claude-501/e.py 2>/dev/null <<'E' || true
E
python3 - <<'E'
def sub(f,ps):
    s=open(f).read()
    for a,b in ps:
        assert s.count(a)==1,(f,a,s.count(a)); s=s.replace(a,b)
    open(f,'w').write(s)
sub('main.lua',[
("    local nuevo = motor.nuevo(love.graphics.getWidth(), love.graphics.getHeight())\n","    local nuevo = motor.nuevo()\n"),
("  mundo = motor.nuevo(love.graphics.getWidth(), love.graphics.getHeight())\n","  -- Sin medidas: el nivel es fijo y `pintar` lo escala a la ventana que haya.\n  mundo = motor.nuevo()\n"),
("""
function love.resize(w, h)
  if mundo then mundo.ancho, mundo.alto = w, h end
end
""",""),
])
sub('src/pintar.lua',[
("""function pintar.mundo(m)
  love.graphics.clear(0.07, 0.08, 0.11)
""","""--- Cómo encaja el nivel en la ventana: escala y esquina superior izquierda.
-- Cabe entero, sin deformarse y centrado; lo que sobra son bandas. No llama a
-- `love.*`, así que se prueba sin abrir una ventana.
function pintar.encaje(anchoVentana, altoVentana, anchoNivel, altoNivel)
  local escala = math.min(anchoVentana / anchoNivel, altoVentana / altoNivel)
  return escala,
    (anchoVentana - anchoNivel * escala) / 2,
    (altoVentana - altoNivel * escala) / 2
end

function pintar.mundo(m)
  love.graphics.clear(0.03, 0.03, 0.05)   -- las bandas

  local escala, dx, dy = pintar.encaje(
    love.graphics.getWidth(), love.graphics.getHeight(), m.ancho, m.alto)
  love.graphics.push()
  love.graphics.translate(dx, dy)
  love.graphics.scale(escala)

  love.graphics.setColor(0.07, 0.08, 0.11)
  love.graphics.rectangle("fill", 0, 0, m.ancho, m.alto)
"""),
("""  love.graphics.rectangle("fill", j.x, j.y, j.w, j.h, 4)
""","""  love.graphics.rectangle("fill", j.x, j.y, j.w, j.h, 4)
  love.graphics.pop()
"""),
("love.graphics.setScissor(x, arriba, w, abajo - arriba)","""-- Con la ventana muy baja no queda sitio, y un alto negativo es un error.
    love.graphics.setScissor(x, arriba, w, math.max(0, abajo - arriba))"""),
])
s=open('tests/motor_spec.lua').read().rstrip()
assert s.endswith('end'); s=s[:-3]+'''
  t("no se sale por la derecha", function (esperar)
    local m = motor.nuevo()
    for _ = 1, 600 do m:actualizar(1 / 60, { derecha = true }) end
    esperar(m.jugador.x + m.jugador.w == m.ancho, "se para justo en el borde")
    esperar(m.jugador.enSuelo, "y sigue apoyado: el suelo llega hasta ahí")
  end)

  t("no atraviesa una plataforma desde abajo", function (esperar)
    local m = motor.nuevo()
    local j, p = m.jugador, m.plataformas[2]
    j.x = p.x + 50
    j.y = m.plataformas[1].y - j.h
    m:actualizar(1 / 60, {})
    m:actualizar(1 / 60, { saltar = true })
    local toco = false
    for _ = 1, 60 do
      m:actualizar(1 / 60, {})
      esperar(j.y >= p.y + p.h, "la cabeza no pasa de la cara de abajo")
      if j.y == p.y + p.h then toco = true end
    end
    esperar(toco, "el salto tiene que llegar a tocarla, o no prueba nada")
  end)

  t("no atraviesa una plataforma de lado", function (esperar)
    for _, caso in ipairs({ "derecha", "izquierda" }) do
      local m = motor.nuevo()
      local j, p = m.jugador, m.plataformas[2]
      local tope = caso == "derecha" and p.x - j.w or p.x + p.w
      j.x = caso == "derecha" and tope - 2 or tope + 2
      j.y = p.y - 10
      m:actualizar(1 / 60, { [caso] = true })
      esperar(j.x == tope, "hacia la " .. caso .. " se para en el canto")
    end
  end)
end
'''
open('tests/motor_spec.lua','w').write(s)
open('tests/pintar_spec.lua','w').write('''-- El encaje del nivel en la ventana. Lo demás de `pintar` se mira a ojo.
return function (t)
  local pintar = require("src.pintar")

  local function encaja(esperar, ancho, alto, escala, dx, dy)
    local e, x, y = pintar.encaje(ancho, alto, 960, 540)
    esperar(e == escala and x == dx and y == dy,
      ("%dx%d: salió escala %s en (%s, %s)"):format(ancho, alto, e, x, y))
  end

  t("ventana del tamaño del nivel: no toca nada", function (esperar)
    encaja(esperar, 960, 540, 1, 0, 0)
  end)

  t("ventana más ancha: bandas a los lados", function (esperar)
    encaja(esperar, 1400, 540, 1, 220, 0)
  end)

  t("ventana más alta: bandas arriba y abajo", function (esperar)
    encaja(esperar, 960, 1080, 1, 0, 270)
  end)

  t("ventana más pequeña: el nivel encoge entero", function (esperar)
    encaja(esperar, 480, 270, 0.5, 0, 0)
  end)
end
''')
sub('tests/correr.lua',[('"tests.motor_spec", ','"tests.motor_spec", "tests.pintar_spec", ')])
sub('entrega/SUPUESTOS.md',[("""  parte. Asumo que se refiere a no reproducir sonidos, lo implemento así y lo
  dejo dicho aquí.*
""","""  parte. Asumo que se refiere a no reproducir sonidos, lo implemento así y lo
  dejo dicho aquí.*
- **R-01, «no se sale de la pantalla».** Asumo que «pantalla» es el nivel
  completo, no la ventana. El nivel mide siempre 960×540 y se escala entero a la
  ventana, con bandas si cambia la proporción.
- **R-01, el panel tapa parte del nivel**, o todo si la ventana es muy pequeña.
  Se deja así: es una herramienta del reto, no parte del juego, y TAB lo esconde.
- **R-01, mantener pulsado el salto hace que el personaje rebote.** El requisito
  no lo define y se deja como venía en el armazón.
""")])
E
rm -f /tmp/claude-501/e.py
love . --test 2>&1 | tail -30
# visual check: scratch copy, no .tm-run, no network
D=/private/tmp/claude-501/-Users-rodrigo-dev-postulaciones-tm-dev-challenge/054aa970-2e4c-49c1-940e-d46c7bbfb931/scratchpad/vis; mkdir -p $D/src; cp src/motor.lua src/pintar.lua $D/src/
cat > $D/conf.lua <<'E'
function love.conf(t) t.identity="r01vis" t.window.width=960 t.window.height=540 t.window.resizable=true end
E
cat > $D/main.lua <<'E'
local M,P=require("src.motor"),require("src.pintar")
local m=M.nuevo(); for _=1,200 do m:actualizar(1/60,{derecha=true}) end
local R={run="x",lista={{id="R-01",titulo="t",cuerpo="c"}},reloj=function()return"0"end,restante=function()return"1"end,base=30,pendientes=1,sincronizado=true}
local tam={{960,540},{1400,540},{500,700},{400,160}}
local i,f=1,0
function love.update() f=f+1 end
function love.draw()
 if f==1 then love.window.setMode(tam[i][1],tam[i][2],{resizable=true}) end
 P.mundo(m); local ok,e=pcall(P.requisitos,R); love.graphics.setScissor()
 if f==5 then print(love.graphics.getWidth(),love.graphics.getHeight(),"panel ok",ok,e)
  P.mundo(m); local n=i; love.graphics.captureScreenshot(function(d) local h=io.open(arg[1].."/s"..n..".png","wb"); h:write(d:encode("png"):getString()); h:close() end) end
 if f>8 then i=i+1; f=0; if not tam[i] then love.event.quit() end end
end
E
love $D; cd $D; ls; sips -g pixelWidth s*.png | tail -4; which magick && magick s1.png s2.png s3.png s4.png -background red -splice 0x6 -append all.png; cd - ; git status --short; git diff main.lua src
```


### Resultado

```
  ok   el jugador cae con la gravedad
  ok   el suelo lo para
  ok   solo salta si está apoyado
  ok   no se sale por los lados
  ok   caerse del mundo devuelve al inicio
  ok   desde el suelo se sube a la primera plataforma
  ok   desde la primera plataforma se sube a la segunda
  ok   no se sale por la derecha
  ok   no atraviesa una plataforma desde abajo
  ok   no atraviesa una plataforma de lado
  ok   ventana del tamaño del nivel: no toca nada
  ok   ventana más ancha: bandas a los lados
  ok   ventana más alta: bandas arriba y abajo
  ok   ventana más pequeña: el nivel encoge entero
  ok   el reloj formatea un minuto y medio
  ok   limitar respeta el rango
  ok   contar cuenta los que cumplen
  ok   porcentaje de la mitad
  ok   decodifica la respuesta de abrir partida
  ok   aguanta acentos, comillas y saltos de línea
  ok   listas vacías y nulos
  ok   un error se devuelve, no revienta
  ok   todos los .lua compilan

23 prueba(s), 0 fallo(s)
960	540	panel ok	true	nil
1400	540	panel ok	true	nil
500	700	panel ok	true	nil
400	160	panel ok	true	nil
conf.lua
main.lua
s1.png
s2.png
s3.png
s4.png
src
/private/tmp/claude-501/-Users-rodrigo-dev-postulaciones-tm-dev-challenge/054aa970-2e4c-49c1-940e-d46c7bbfb931/scratchpad/vis/s3.png
  pixelWidth: 500
/private/tmp/claude-501/-Users-rodrigo-dev-postulaciones-tm-dev-challenge/054aa970-2e4c-49c1-940e-d46c7bbfb931/scratchpad/vis/s4.png
  pixelWidth: 400
magick not found
 M entrega/SUPUESTOS.md
 M main.lua
 M src/pintar.lua
 M tests/correr.lua
 M tests/motor_spec.lua
?? GLOSSARY.md
?? entrega/PLAN-SELLADO.md
?? entrega/REQUISITOS-RECIBIDOS.md
?? tests/pintar_spec.lua
diff --git a/main.lua b/main.lua
index eba37a5..392e7c2 100644
--- a/main.lua
+++ b/main.lua
@@ -59,7 +59,7 @@ local function recargar()
   local ok, err = pcall(function ()
     motor = require("src.motor")
     pintar = require("src.pintar")
-    local nuevo = motor.nuevo(love.graphics.getWidth(), love.graphics.getHeight())
+    local nuevo = motor.nuevo()
     -- Se conserva dónde estabas: recargar no debería devolverte al principio.
     if mundo and mundo.jugador and nuevo.jugador then
       nuevo.jugador.x, nuevo.jugador.y = mundo.jugador.x, mundo.jugador.y
@@ -116,7 +116,8 @@ function love.load(args)
   -- sin acordarse del argumento.
   if not requisitos.run and not plan.activo then requisitos.reanudar(ENDPOINT) end
 
-  mundo = motor.nuevo(love.graphics.getWidth(), love.graphics.getHeight())
+  -- Sin medidas: el nivel es fijo y `pintar` lo escala a la ventana que haya.
+  mundo = motor.nuevo()
 end
 
 function love.update(dt)
@@ -222,7 +223,3 @@ end
 function love.wheelmoved(_, dy)
   if panel then pintar.rueda(dy) end
 end
-
-function love.resize(w, h)
-  if mundo then mundo.ancho, mundo.alto = w, h end
-end
diff --git a/src/pintar.lua b/src/pintar.lua
index c026766..4f3d8ee 100644
--- a/src/pintar.lua
+++ b/src/pintar.lua
@@ -2,8 +2,27 @@
 -- fichero, deja de poder probarse sin abrir una ventana.
 local pintar = {}
 
+--- Cómo encaja el nivel en la ventana: escala y esquina superior izquierda.
+-- Cabe entero, sin deformarse y centrado; lo que sobra son bandas. No llama a
+-- `love.*`, así que se prueba sin abrir una ventana.
+function pintar.encaje(anchoVentana, altoVentana, anchoNivel, altoNivel)
+  local escala = math.min(anchoVentana / anchoNivel, altoVentana / altoNivel)
+  return escala,
+    (anchoVentana - anchoNivel * escala) / 2,
+    (altoVentana - altoNivel * escala) / 2
+end
+
 function pintar.mundo(m)
-  love.graphics.clear(0.07, 0.08, 0.11)
+  love.graphics.clear(0.03, 0.03, 0.05)   -- las bandas
+
+  local escala, dx, dy = pintar.encaje(
+    love.graphics.getWidth(), love.graphics.getHeight(), m.ancho, m.alto)
+  love.graphics.push()
+  love.graphics.translate(dx, dy)
+  love.graphics.scale(escala)
+
+  love.graphics.setColor(0.07, 0.08, 0.11)
+  love.graphics.rectangle("fill", 0, 0, m.ancho, m.alto)
 
   love.graphics.setColor(0.18, 0.21, 0.27)
   for _, p in ipairs(m.plataformas) do
@@ -13,6 +32,7 @@ function pintar.mundo(m)
   local j = m.jugador
   love.graphics.setColor(0.31, 0.61, 0.98)
   love.graphics.rectangle("fill", j.x, j.y, j.w, j.h, 4)
+  love.graphics.pop()
 
   love.graphics.setColor(0.55, 0.6, 0.7)
   love.graphics.print(
@@ -76,7 +96,8 @@ function pintar.requisitos(R, copiado)
     -- pantalla y no hay forma de leerlos.
     local arriba = y + 72 + fuente:getHeight() * #lineasAyuda + 8
     local abajo = love.graphics.getHeight() - 56
-    love.graphics.setScissor(x, arriba, w, abajo - arriba)
+    -- Con la ventana muy baja no queda sitio, y un alto negativo es un error.
+    love.graphics.setScissor(x, arriba, w, math.max(0, abajo - arriba))
     local dy = arriba + 6 - pintar.scroll
     for i, r in ipairs(R.lista) do
       -- El número delante es la tecla que lo copia: trabajar es mandarle uno al
```


### 🔧 Read · 04:51:23

```
{
  "file_path": "/private/tmp/claude-501/-Users-rodrigo-dev-postulaciones-tm-dev-challenge/054aa970-2e4c-49c1-940e-d46c7bbfb931/scratchpad/vis/s2.png"
}
```


### Resultado

```
[imagen]
```


### 🔧 Read · 04:51:23

```
{
  "file_path": "/private/tmp/claude-501/-Users-rodrigo-dev-postulaciones-tm-dev-challenge/054aa970-2e4c-49c1-940e-d46c7bbfb931/scratchpad/vis/s3.png"
}
```


### Resultado

```
[imagen]
```


### 🔧 Read · 04:51:24

```
{
  "file_path": "/private/tmp/claude-501/-Users-rodrigo-dev-postulaciones-tm-dev-challenge/054aa970-2e4c-49c1-940e-d46c7bbfb931/scratchpad/vis/s4.png"
}
```


### Resultado

```
[imagen]
```


## 🤖 Agente · 04:51:30

**R-01 está implementado, pero sin commit: falta tu prueba a mano.** El nivel ahora mide siempre 960×540 y se escala entero a la ventana. Las 23 pruebas pasan (7 son nuevas). También dibujé el nivel en ventanas de 1400×540, 500×700 y 400×160, y se ven el suelo, las dos plataformas y el personaje.

## Tu prueba
Cierra el juego y vuelve a abrirlo con `love .`. **F5 no basta esta vez**, porque no recarga `main.lua`. La partida y el reloj se retoman solos.

1. Esconde el panel con TAB.
2. Corre hasta los dos bordes y sube a las dos plataformas.
3. Salta contra una plataforma desde abajo y de lado.
4. Encoge y ensancha la ventana: el personaje debe verse siempre.

## Qué cambió
- **Nivel fijo:** [main.lua](/Users/rodrigo/dev/postulaciones/tm-dev-challenge/main.lua) ya no usa el tamaño de la ventana para crearlo.
- **Escalado:** está en `pintar.encaje`, dentro de [pintar.lua](/Users/rodrigo/dev/postulaciones/tm-dev-challenge/src/pintar.lua). La física no cambió.
- **Pruebas:** están en [motor_spec.lua](/Users/rodrigo/dev/postulaciones/tm-dev-challenge/tests/motor_spec.lua) y [pintar_spec.lua](/Users/rodrigo/dev/postulaciones/tm-dev-challenge/tests/pintar_spec.lua).
- **Supuestos:** los tres que acordamos están en [SUPUESTOS.md](/Users/rodrigo/dev/postulaciones/tm-dev-challenge/entrega/SUPUESTOS.md).

**Un arreglo que no habíamos hablado:** con el panel abierto y la ventana muy baja, el recorte de la lista de requisitos recibía un alto negativo, que LÖVE trata como error. Lo limité a cero, y a 400×160 el panel ya se dibuja sin fallar.

En ventanas estrechas, la línea de ayuda de arriba se corta, porque acordamos no escalar los textos.

Si todo va bien, dime «commit» y hago el de `R-01`. Después seguimos con **R-14**.


## 🧑 Usuario · 04:52:40

Ya lo probé, haz el commit


### 🔧 Bash · 04:52:47

Run tests, commit R-01 on a branch, and check for new requirements

```
cd /Users/rodrigo/dev/postulaciones/tm-dev-challenge; love . --test 2>&1 | tail -1 && git switch -c reto && git add GLOSSARY.md entrega/SUPUESTOS.md main.lua src/pintar.lua tests/correr.lua tests/motor_spec.lua tests/pintar_spec.lua && git commit -q -F - <<'E'
R-01: nivel fijo escalado a la ventana y pruebas de colisión

El nivel mide siempre 960×540 y se dibuja escalado y centrado. Antes, al
redimensionar la ventana, el personaje podía quedar fuera de la vista o
caerse por el final del suelo.

También evita un alto negativo en el recorte del panel con ventanas muy
bajas, y anota los supuestos de R-01 y el glosario del juego.

Co-Authored-By: Claude Opus 5.6 <noreply@anthropic.com>
E
git log --stat -1; git status --short; cat entrega/REQUISITOS-RECIBIDOS.md; date -u
```


### Resultado

```
23 prueba(s), 0 fallo(s)
Switched to a new branch 'reto'
commit b72353f0b815ce9a2aa19296eea96d79f65de5f9
Author: Rodrigo Pérez <rodrigop_23@outlook.es>
Date:   Mon Dec 21 23:52:48 2026 -0500

    R-01: nivel fijo escalado a la ventana y pruebas de colisión
    
    El nivel mide siempre 960×540 y se dibuja escalado y centrado. Antes, al
    redimensionar la ventana, el personaje podía quedar fuera de la vista o
    caerse por el final del suelo.
    
    También evita un alto negativo en el recorte del panel con ventanas muy
    bajas, y anota los supuestos de R-01 y el glosario del juego.
    
    Co-Authored-By: Claude Opus 5.6 <noreply@anthropic.com>

 GLOSSARY.md           | 29 +++++++++++++++++++++++++++++
 entrega/SUPUESTOS.md  |  7 +++++++
 main.lua              |  9 +++------
 src/pintar.lua        | 25 +++++++++++++++++++++++--
 tests/correr.lua      |  2 +-
 tests/motor_spec.lua  | 35 +++++++++++++++++++++++++++++++++++
 tests/pintar_spec.lua | 26 ++++++++++++++++++++++++++
 7 files changed, 124 insertions(+), 9 deletions(-)
?? entrega/PLAN-SELLADO.md
?? entrega/REQUISITOS-RECIBIDOS.md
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
Tue Dec 22 04:52:48 UTC 2026
```


## 🤖 Agente · 04:52:56

**R-01 está en el commit `b72353f`, con las 23 pruebas en verde.**

- **Rama:** lo hice en una rama nueva, `reto`, para no escribir directo en `main`. Antes de entregar hay que fusionarla, porque quien abra tu repo verá `main`. Si prefieres seguir en `main`, dímelo y la fusiono ya.
- **Sin commit todavía:** `PLAN-SELLADO.md` y `REQUISITOS-RECIBIDOS.md`. El juego sigue escribiendo en el segundo, así que conviene subirlos al final. También faltará `entrega/chat.md`, que es obligatorio.

## Lo que sigue
Van unos 13 minutos de 30 y hay tres requisitos esperando. Propongo este orden:

1. **R-14, pruebas de utilidades.** Al leer `util.lua` encontré tres errores que las pruebas actuales no detectan:
   - `reloj(65)` da `1:5` en vez de `1:05`.
   - `contar` se salta el último elemento de la lista.
   - `porcentaje` dice que redondea, pero trunca: 2 de 3 da 66 en vez de 67.
2. **R-20, doble salto.** Cambia lo que decidimos en R-01: si mantener pulsado sigue contando como saltar, el segundo salto se gastaría solo en el fotograma siguiente.
3. **R-18, que el nivel se lea de un vistazo.** Son sobre todo colores y contraste.

Para ahorrar tiempo, te pregunto por los dos primeros a la vez:

❓ **Q1** - **R-14**: ¿Corrijo los tres errores además de escribir las pruebas?

➡️ Sí. Si no, las pruebas fallarían o darían por bueno un resultado incorrecto.

---

❓ **Q2** - **R-20, pulsación**: ¿El segundo salto exige soltar la tecla y volver a pulsarla, mientras que mantenerla sigue rebotando en el suelo como ahora?

➡️ Sí. Respeta lo que ya decidiste y hace que el doble salto se pueda controlar.

---

❓ **Q3** - **R-20, caída**: Si el personaje cae de una plataforma sin haber saltado, ¿puede saltar una vez en el aire?

➡️ Sí, una sola. El requisito habla de «una segunda vez», así que lo anotaría como supuesto.

---

❓ **Q4** - **R-20, fuerza**: ¿El segundo salto tiene la misma fuerza que el primero?

➡️ Sí. Es lo más simple y el requisito no pide otra cosa.

Con un «sí a todo» hago R-14 y R-20 seguidos, un commit por cada uno.


## 🧑 Usuario · 04:54:09

```
<command-message>grill-with-docs</command-message>
<command-name>/grill-with-docs</command-name>
<command-args>[REQUISITOS-RECIBIDOS.md](entrega/REQUISITOS-RECIBIDOS.md) Vamos por partes, continuemos con el punto 14, por favor.</command-args>
```


### Texto cargado por la herramienta · 04:54:09

```
Base directory for this skill: /Users/rodrigo/dev/postulaciones/tm-dev-challenge/.claude/skills/grill-with-docs

Call the Skill tool twice, for "grilling" and "domain-modeling".


ARGUMENTS: [REQUISITOS-RECIBIDOS.md](entrega/REQUISITOS-RECIBIDOS.md) Vamos por partes, continuemos con el punto 14, por favor.
```


### 🔧 Skill · 04:54:11

```
{
  "skill": "grilling"
}
```


### 🔧 Skill · 04:54:11

```
{
  "skill": "domain-modeling"
}
```


### Resultado

```
Launching skill: grilling
```


### Texto cargado por la herramienta · 04:54:11

````
Base directory for this skill: /Users/rodrigo/dev/postulaciones/tm-dev-challenge/.claude/skills/grilling

Interview the user relentlessly until you reach a shared understanding. Map this as a **design tree**: every decision branches into the decisions that hang off it.

Work the tree in **rounds**. The **frontier** is every decision whose prerequisites are already settled: the questions you can ask _now_ without guessing at answers you haven't heard yet. Ask the whole frontier in one round: number each question and give your recommended answer. Then wait for the user's answers before the next round.

Format a round like so:

```
❓ **Q1** - **<question title>**: <question body, might be multiple paragraphs, including multiple choices>

➡️ <your recommended answer>

---

❓ **Q2** - **<question title>**: <question body, might be multiple paragraphs, including multiple choices>

➡️ <your recommended answer>
```

Word each question so "yes" accepts your recommended answer.

Each round the user answers reshapes the tree: settled decisions push the frontier outward and unblock questions that depended on them. Recompute the frontier and ask the next round. A question whose answer depends on another question still open in this round belongs to a _later_ round, not this one.

Finding _facts_ is your job, never the user's. When a frontier question needs a fact from the environment (filesystem, tools, etc.), dispatch a sub-agent with a fresh context window to find it; don't ask the user for anything you could look up yourself. The _decisions_ are the user's: put each to them and wait.

The session is done when the frontier is empty: every branch of the design tree visited, every fact looked up, nothing left silently assumed. Do not act on it until the user confirms you have reached a shared understanding.
````


### Resultado

```
Launching skill: domain-modeling
```


### Texto cargado por la herramienta · 04:54:11

````
Base directory for this skill: /Users/rodrigo/dev/postulaciones/tm-dev-challenge/.claude/skills/domain-modeling

# Domain Modeling

Actively build and sharpen the project's domain model as you design. This is the *active* discipline: challenging terms, inventing edge-case scenarios, and writing the glossary and decisions down the moment they crystallise. (Merely *reading* `GLOSSARY.md` for vocabulary is not this skill: that's a one-line habit any skill can do. This skill is for when you're changing the model, not just consuming it.)

## File structure

Most repos have a single [bounded context](https://martinfowler.com/bliki/BoundedContext.html), in the DDD sense:

```
/
├── GLOSSARY.md
├── docs/
│   └── adr/
│       ├── 0001-event-sourced-orders.md
│       └── 0002-postgres-for-write-model.md
└── src/
```

If a `GLOSSARY-MAP.md` exists at the root, the repo has multiple contexts. The map points to where each one lives:

```
/
├── GLOSSARY-MAP.md
├── docs/
│   └── adr/                          ← system-wide decisions
├── src/
│   ├── ordering/
│   │   ├── GLOSSARY.md
│   │   └── docs/adr/                 ← context-specific decisions
│   └── billing/
│       ├── GLOSSARY.md
│       └── docs/adr/
```

Create files lazily: only when you have something to write. If no `GLOSSARY.md` exists, create one when the first term is resolved. If no `docs/adr/` exists, create it when the first ADR is needed.

## During the session

### Challenge against the glossary

When the user uses a term that conflicts with the existing language in `GLOSSARY.md`, call it out immediately. "Your glossary defines 'cancellation' as X, but you seem to mean Y. Which is it?"

### Sharpen fuzzy language

When the user uses vague or overloaded terms, propose a precise canonical term. "You're saying 'account': do you mean the Customer or the User? Those are different things."

### Discuss concrete scenarios

When domain relationships are being discussed, stress-test them with specific scenarios. Invent scenarios that probe edge cases and force the user to be precise about the boundaries between concepts.

### Cross-reference with code

When the user states how something works, check whether the code agrees. If you find a contradiction, surface it: "Your code cancels entire Orders, but you just said partial cancellation is possible. Which is right?"

### Update GLOSSARY.md inline

When a term is resolved, update `GLOSSARY.md` right there. Don't batch these up: capture them as they happen. Use the format in [GLOSSARY-FORMAT.md](./GLOSSARY-FORMAT.md).

`GLOSSARY.md` should be totally devoid of implementation details. Do not treat `GLOSSARY.md` as a spec, a scratch pad, or a repository for implementation decisions. It is a glossary and nothing else.

### Offer ADRs sparingly

Only offer to create an ADR when all three are true:

1. **Hard to reverse**: the cost of changing your mind later is meaningful
2. **Surprising without context**: a future reader will wonder "why did they do it this way?"
3. **The result of a real trade-off**: there were genuine alternatives and you picked one for specific reasons

If any of the three is missing, skip the ADR. Use the format in [ADR-FORMAT.md](./ADR-FORMAT.md).
````


### 🔧 Bash · 04:54:15

Find uses of the utilities and probe their edge cases

```
cd /Users/rodrigo/dev/postulaciones/tm-dev-challenge; grep -rn "util" --include=*.lua . | grep -v "^./src/util\|^./tests/util"; grep -n "reloj\|%02d" src/requisitos.lua | head
D=/private/tmp/claude-501/-Users-rodrigo-dev-postulaciones-tm-dev-challenge/054aa970-2e4c-49c1-940e-d46c7bbfb931/scratchpad/util; mkdir -p $D/src; cp src/util.lua $D/src/
echo 'function love.conf(t) t.modules.window=false t.modules.graphics=false end' > $D/conf.lua
cat > $D/main.lua <<'E'
local u=require("src.util")
local function p(n,f,...) print(n,pcall(f,...)) end
for _,s in ipairs{0,5,59.9,60,65,600,3599,3600,3725,-1,-5,-65} do p("reloj "..s,u.reloj,s) end
local si=function() return true end
p("contar {}",u.contar,{},si) p("contar {1}",u.contar,{1},si) p("contar 3",u.contar,{1,2,3},si)
p("limitar min>max",u.limitar,5,10,0)
for _,c in ipairs{{2,3},{1,3},{1,200},{199,200},{0,5},{5,5},{7,5},{-1,3},{0,0},{5,0},{5,-10}} do p("pct "..c[1].."/"..c[2],u.porcentaje,c[1],c[2]) end
love.event.quit()
E
love $D; date -u
```


### Resultado

```
tests/correr.lua:28:  for _, fichero in ipairs({ "tests.motor_spec", "tests.pintar_spec", "tests.util_spec", "tests.json_spec", "tests.sintaxis_spec" }) do
tests/util_spec.lua:2:  Pruebas de `src/util.lua`. Están en verde.
tests/util_spec.lua:9:  local util = require("src.util")
tests/util_spec.lua:12:    esperar(util.reloj(90) == "1:30", "90 s deberían ser 1:30, salió " .. util.reloj(90))
tests/util_spec.lua:16:    esperar(util.limitar(5, 0, 10) == 5, "dentro del rango no toca nada")
tests/util_spec.lua:17:    esperar(util.limitar(-3, 0, 10) == 0, "por debajo lo sube al mínimo")
tests/util_spec.lua:18:    esperar(util.limitar(99, 0, 10) == 10, "por encima lo baja al máximo")
tests/util_spec.lua:23:    local n = util.contar(monedas, function (m) return m.tomada end)
tests/util_spec.lua:28:    esperar(util.porcentaje(5, 10) == 50, "5 de 10 es 50%")
src/util.lua:12:local util = {}
src/util.lua:15:function util.reloj(segundos)
src/util.lua:22:function util.limitar(v, min, max)
src/util.lua:29:function util.contar(lista, cumple)
src/util.lua:38:function util.porcentaje(parte, total)
src/util.lua:43:return util
5:  candidato y se abren con el reloj. No se pueden pedir por adelantado y no hay
21:  -- El reloj lo lleva el servidor, pero entre consulta y consulta corre aquí:
26:  -- partida de media hora, y un reloj que miente es peor que no tener reloj.
168:  -- diferencia con UTC para que lo que se enseña sea la hora del reloj de pared.
258:function R.reloj()
260:  return ("%02d:%02d:%02d"):format(math.floor(s / 3600), math.floor(s % 3600 / 60), s % 60)
269:  return ("quedan %02d:%02d"):format(math.floor(s / 60), s % 60)
reloj 0	true	0:0
reloj 5	true	0:5
reloj 59.9	true	0:59
reloj 60	true	1:0
reloj 65	true	1:5
reloj 600	true	10:0
reloj 3599	true	59:59
reloj 3600	true	60:0
reloj 3725	true	62:5
reloj -1	true	-1:59
reloj -5	true	-1:55
reloj -65	true	-2:55
contar {}	true	0
contar {1}	true	0
contar 3	true	2
limitar min>max	true	10
pct 2/3	true	66
pct 1/3	true	33
pct 1/200	true	0
pct 199/200	true	99
pct 0/5	true	0
pct 5/5	true	100
pct 7/5	true	140
pct -1/3	true	-34
pct 0/0	true	0
pct 5/0	true	0
pct 5/-10	true	-50
Tue Dec 22 04:54:16 UTC 2026
```


## 🤖 Agente · 04:54:25

**R-14 pide probar las cuatro funciones de `util.lua`, y tres fallan en casos normales.** Las ejecuté con casos normales y bordes. El juego todavía no usa ninguna, así que corregirlas ahora no rompe nada.

| Función | Entrada | Da | Debería dar |
|---|---|---|---|
| `reloj` | 65 s | `1:5` | `1:05` |
| `reloj` | −5 s | `-1:55` | sin definir (Q2) |
| `contar` | 3 elementos que cumplen | 2 | 3 |
| `porcentaje` | 2 de 3 | 66 | 67, porque su comentario dice «redondeado» |
| `limitar` | todos los casos con rango válido | correcto | igual |

---

❓ **Q1** - **Corregir**: ¿Corrijo los tres errores en el mismo commit que las pruebas?

➡️ Sí. El requisito solo pide pruebas, pero no pueden quedar en verde sin corregirlos o sin dar por bueno un resultado incorrecto. Lo anoto en `SUPUESTOS.md`.

---

❓ **Q2** - **Tiempo negativo**: ¿`reloj` muestra `0:00` si recibe segundos negativos?

➡️ Sí. Una cuenta atrás puede pasarse de cero por una fracción de segundo, y `-1:55` no tiene sentido en pantalla.

---

❓ **Q3** - **Una hora o más**: ¿Dejamos que los minutos sigan creciendo, de modo que 3725 s sea `62:05`?

➡️ Sí. El comentario de la función promete `m:ss`, sin horas.

---

❓ **Q4** - **Porcentajes fuera de 0–100**: ¿Dejamos que 7 de 5 dé 140 y que un total de 0 dé 0, como ahora?

➡️ Sí. Ocultar un 140 taparía un error de quien llama a la función, y para acotarlo ya existe `limitar`.

---

❓ **Q5** - **Rango invertido en `limitar`** (mínimo mayor que máximo): ¿Lo dejamos sin definir y sin prueba?

➡️ Sí. Es un error de quien llama, y una prueba convertiría en regla un resultado accidental. Lo anoto.

---

## Si aceptas todo, haré esto
- **Código:** corregir `reloj`, `contar` y `porcentaje`; `limitar` no se toca.
- **Pruebas:**
  - `reloj`: 0, 5, 59.9, 60, 65, 3725 y negativos.
  - `limitar`: los dos límites exactos.
  - `contar`: lista vacía, un solo elemento, ninguno, todos y solo el último.
  - `porcentaje`: 0 %, 100 %, redondeo hacia arriba y hacia abajo, más de 100 y total 0.
- **Orden:** primero las pruebas, para verlas fallar, y después la corrección.
- **Cierre:** suite en verde y un commit `R-14: …`. No hace falta prueba a mano, porque nada de esto se ve aún en el juego.

No quedan preguntas después de estas. Un **«sí a todo»** vale como confirmación y lo implemento directamente. Van unos 15 minutos de 30.


## 🧑 Usuario · 04:57:06

Sobre la pregunta 1, sigue tu recomendación. Sobre la pregunta 2, sigue tu recomendación. No tiene sentido mostrar segundos ni minutos negativos.

Sobre la pregunta 3, sigue tu recomendación. No mostrar horas que siga el mismo formato de minutos y segundos.

Sobre la pregunta 4 no me queda muy claro, explícame bien por favor. Sobre la pregunta 5 también explícame, que no me queda muy claro.


## 🤖 Agente · 04:57:13

Las dos preguntas tratan de lo mismo: qué hacer cuando la función recibe datos raros.

## Q4 - `porcentaje` fuera de 0–100

`porcentaje(parte, total)` responde «¿qué porcentaje del total llevo?». Con 5 monedas de 10, da 50.

**Caso A: la parte es mayor que el total.** El nivel tiene 5 monedas y el marcador dice que recogiste 7. Eso no debería pasar: habría un error en otro sitio, por ejemplo una moneda contada dos veces.
- **Dejarlo como está:** muestra `140 %`. Se ve raro, y así descubres el error.
- **Limitarlo a 100:** muestra `100 %`. Parece correcto y el error queda escondido.

**Caso B: el total es 0.** El nivel no tiene monedas. Dividir entre cero no da un número útil, así que la función ya devuelve `0`.

➡️ **Recomiendo dejar ambos como están** y añadir una prueba para cada uno. No cambia el código.

---

## Q5 - Rango invertido en `limitar`

`limitar(v, min, max)` mantiene un valor entre dos topes. Con topes 0 y 10, un 15 se queda en 10 y un −3 sube a 0.

**El caso raro:** alguien escribe los topes al revés, `limitar(5, 10, 0)`. Eso pide un número que sea a la vez mayor que 10 y menor que 0, y no existe. Hoy devuelve 10, pero solo porque comprueba el mínimo primero.

- **No probarlo:** queda como mal uso de la función, anotado en `SUPUESTOS.md`.
- **Probar que da 10:** ese resultado casual pasaría a ser una regla que habría que mantener.
- **Intercambiar los topes o lanzar un error:** es añadir un comportamiento que nadie ha pedido.

➡️ **Recomiendo no probarlo y anotarlo.** Tampoco cambia el código.

---

¿Te parece bien dejar las dos así? Con un **«sí»** queda todo acordado e implemento R-14.


## 🧑 Usuario · 04:58:25

Sí, dejemos las dos así, implementa R-14


## 🤖 Agente · 04:58:26

Primero las pruebas, para verlas fallar.


### 🔧 Bash · 04:58:44

Write failing tests, fix utilities, verify, and commit R-14

```
cd /Users/rodrigo/dev/postulaciones/tm-dev-challenge; cat > tests/util_spec.lua <<'E'
-- Pruebas de `src/util.lua`: casos normales y bordes de cada función.
return function (t)
  local util = require("src.util")

  -- Compara y, si falla, dice qué salió.
  local function igual(esperar, salio, debia, caso)
    esperar(salio == debia,
      ("%s: debería ser %s, salió %s"):format(caso, tostring(debia), tostring(salio)))
  end

  t("reloj: minutos y segundos, siempre con dos cifras en los segundos", function (esperar)
    igual(esperar, util.reloj(90), "1:30", "90 s")
    igual(esperar, util.reloj(65), "1:05", "65 s")
    igual(esperar, util.reloj(5), "0:05", "5 s")
  end)

  t("reloj: bordes del minuto", function (esperar)
    igual(esperar, util.reloj(0), "0:00", "0 s")
    igual(esperar, util.reloj(59.9), "0:59", "59.9 s no adelanta el minuto")
    igual(esperar, util.reloj(60), "1:00", "60 s")
  end)

  t("reloj: pasada la hora siguen creciendo los minutos", function (esperar)
    igual(esperar, util.reloj(3725), "62:05", "3725 s")
  end)

  t("reloj: un tiempo negativo se enseña como cero", function (esperar)
    igual(esperar, util.reloj(-0.01), "0:00", "-0.01 s")
    igual(esperar, util.reloj(-65), "0:00", "-65 s")
  end)

  t("limitar: dentro no toca, fuera lleva al tope", function (esperar)
    igual(esperar, util.limitar(5, 0, 10), 5, "dentro")
    igual(esperar, util.limitar(-3, 0, 10), 0, "por debajo")
    igual(esperar, util.limitar(99, 0, 10), 10, "por encima")
  end)

  t("limitar: los topes entran en el rango", function (esperar)
    igual(esperar, util.limitar(0, 0, 10), 0, "justo el mínimo")
    igual(esperar, util.limitar(10, 0, 10), 10, "justo el máximo")
    igual(esperar, util.limitar(7, 3, 3), 3, "rango de un solo valor")
  end)

  local function tomada(m) return m.tomada end
  local SI, NO = { tomada = true }, { tomada = false }

  t("contar: cuenta solo los que cumplen", function (esperar)
    igual(esperar, util.contar({ SI, NO, SI, NO }, tomada), 2, "dos de cuatro")
    igual(esperar, util.contar({ SI, SI, SI }, tomada), 3, "todos")
    igual(esperar, util.contar({ NO, NO }, tomada), 0, "ninguno")
  end)

  t("contar: bordes de la lista", function (esperar)
    igual(esperar, util.contar({}, tomada), 0, "lista vacía")
    igual(esperar, util.contar({ SI }, tomada), 1, "un solo elemento")
    igual(esperar, util.contar({ NO, NO, SI }, tomada), 1, "solo cumple el último")
  end)

  t("porcentaje: exactos y redondeo al más cercano", function (esperar)
    igual(esperar, util.porcentaje(5, 10), 50, "5 de 10")
    igual(esperar, util.porcentaje(2, 3), 67, "2 de 3 sube")
    igual(esperar, util.porcentaje(1, 3), 33, "1 de 3 baja")
    igual(esperar, util.porcentaje(1, 8), 13, "12.5 justo sube")
  end)

  t("porcentaje: bordes", function (esperar)
    igual(esperar, util.porcentaje(0, 5), 0, "nada")
    igual(esperar, util.porcentaje(5, 5), 100, "todo")
    igual(esperar, util.porcentaje(7, 5), 140, "más que el total no se oculta")
    igual(esperar, util.porcentaje(0, 0), 0, "total cero, parte cero")
    igual(esperar, util.porcentaje(5, 0), 0, "total cero")
  end)
end
E
echo "== ROJO"; love . --test 2>&1 | grep -A6 "FALLA\|prueba(s)"
python3 - <<'E'
def sub(f,ps):
    s=open(f).read()
    for a,b in ps:
        assert s.count(a)==1,a; s=s.replace(a,b)
    open(f,'w').write(s)
sub('src/util.lua',[
('''--- Segundos → "m:ss", para marcadores y relojes.
function util.reloj(segundos)
''','''--- Segundos → "m:ss", para marcadores y relojes. Un tiempo negativo es 0:00.
function util.reloj(segundos)
  segundos = math.max(0, segundos)
'''),
('  return m .. ":" .. s\n','  return ("%d:%02d"):format(m, s)\n'),
('for i = 1, #lista - 1 do','for i = 1, #lista do'),
('--- Porcentaje de `parte` sobre `total`, redondeado.','--- Porcentaje de `parte` sobre `total`, redondeado al entero más cercano.'),
('math.floor(parte / total * 100)','math.floor(parte / total * 100 + 0.5)'),
])
sub('entrega/SUPUESTOS.md',[('''  no lo define y se deja como venía en el armazón.
''','''  no lo define y se deja como venía en el armazón.
- **R-14 pide pruebas, y además corregí `util.lua`.** Tres funciones no hacían lo
  que dicen: `reloj(65)` daba `1:5`, `contar` se saltaba el último elemento y
  `porcentaje` truncaba en vez de redondear.
- **R-14, `reloj`:** un tiempo negativo se enseña como `0:00`, y pasada la hora
  siguen creciendo los minutos (`62:05`).
- **R-14, `porcentaje`:** más del 100 % no se limita, para no esconder un error de
  quien llama. Con total 0 devuelve 0.
- **R-14, `limitar` con el mínimo mayor que el máximo** queda sin definir y sin
  prueba: es un mal uso de la función, no un caso que haya que sostener.
''')])
E
echo "== VERDE"; love . --test 2>&1 | grep "FALLA\|prueba(s)"
love . --test >/dev/null 2>&1; rc=$?; echo rc $rc
git diff src/util.lua
if [ $rc = 0 ]; then git add src/util.lua tests/util_spec.lua entrega/SUPUESTOS.md && git commit -q -F - <<'E'
R-14: pruebas de todas las utilidades y tres correcciones

Cubre casos normales y bordes de reloj, limitar, contar y porcentaje.
Las pruebas destaparon tres errores, corregidos aquí: reloj no rellenaba
los segundos con cero, contar se saltaba el último elemento y porcentaje
truncaba en vez de redondear.

Co-Authored-By: Claude Opus 5.6 <noreply@anthropic.com>
E
fi
git log --oneline -2; git status --short; tail -n +22 entrega/REQUISITOS-RECIBIDOS.md; date -u
```


### Resultado

```
== ROJO
  FALLA reloj: minutos y segundos, siempre con dos cifras en los segundos
         65 s: debería ser 1:05, salió 1:5
         5 s: debería ser 0:05, salió 0:5
  FALLA reloj: bordes del minuto
         0 s: debería ser 0:00, salió 0:0
         60 s: debería ser 1:00, salió 1:0
  FALLA reloj: pasada la hora siguen creciendo los minutos
         3725 s: debería ser 62:05, salió 62:5
  FALLA reloj: un tiempo negativo se enseña como cero
         -0.01 s: debería ser 0:00, salió -1:59
         -65 s: debería ser 0:00, salió -2:55
  ok   limitar: dentro no toca, fuera lleva al tope
  ok   limitar: los topes entran en el rango
  FALLA contar: cuenta solo los que cumplen
         todos: debería ser 3, salió 2
  FALLA contar: bordes de la lista
         un solo elemento: debería ser 1, salió 0
         solo cumple el último: debería ser 1, salió 0
  FALLA porcentaje: exactos y redondeo al más cercano
         2 de 3 sube: debería ser 67, salió 66
         12.5 justo sube: debería ser 13, salió 12
  ok   porcentaje: bordes
  ok   decodifica la respuesta de abrir partida
  ok   aguanta acentos, comillas y saltos de línea
  ok   listas vacías y nulos
--
29 prueba(s), 7 fallo(s)
== VERDE
29 prueba(s), 0 fallo(s)
rc 0
diff --git a/src/util.lua b/src/util.lua
index ce3c093..0a25d43 100644
--- a/src/util.lua
+++ b/src/util.lua
@@ -11,11 +11,12 @@
 
 local util = {}
 
---- Segundos → "m:ss", para marcadores y relojes.
+--- Segundos → "m:ss", para marcadores y relojes. Un tiempo negativo es 0:00.
 function util.reloj(segundos)
+  segundos = math.max(0, segundos)
   local m = math.floor(segundos / 60)
   local s = math.floor(segundos % 60)
-  return m .. ":" .. s
+  return ("%d:%02d"):format(m, s)
 end
 
 --- Mantiene `v` entre `min` y `max`.
@@ -28,16 +29,16 @@ end
 --- Cuántos elementos de la lista cumplen la condición.
 function util.contar(lista, cumple)
   local n = 0
-  for i = 1, #lista - 1 do
+  for i = 1, #lista do
     if cumple(lista[i]) then n = n + 1 end
   end
   return n
 end
 
---- Porcentaje de `parte` sobre `total`, redondeado.
+--- Porcentaje de `parte` sobre `total`, redondeado al entero más cercano.
 function util.porcentaje(parte, total)
   if total == 0 then return 0 end
-  return math.floor(parte / total * 100)
+  return math.floor(parte / total * 100 + 0.5)
 end
 
 return util
e1d00be R-14: pruebas de todas las utilidades y tres correcciones
b72353f R-01: nivel fijo escalado a la ventana y pruebas de colisión
?? entrega/PLAN-SELLADO.md
?? entrega/REQUISITOS-RECIBIDOS.md
Se puede saltar una segunda vez en el aire, y solo una, hasta volver a tocar suelo.

## [R-18] El nivel se tiene que leer de un vistazo

*llegó en el minuto 12 · feature*

Ahora mismo cuesta distinguir dónde está el jugador y dónde las plataformas. Que se entienda en el primer segundo, sin mirar dos veces.

## [R-24] Las plataformas móviles te llevan, no te empotran

*llegó en el minuto 16 · feature*

Una plataforma que se mueve en horizontal debe arrastrarte encima sin meterte dentro de otra cosa ni dejarte temblando.
Tue Dec 22 04:58:46 UTC 2026
```


## 🤖 Agente · 04:58:53

**R-14 está terminado, en el commit `e1d00be`.** Primero escribí las pruebas y 7 fallaron; con la corrección pasan las 29 de la suite.

- **Correcciones en [util.lua](/Users/rodrigo/dev/postulaciones/tm-dev-challenge/src/util.lua):**
  - `reloj` pone siempre dos cifras en los segundos y muestra `0:00` si el tiempo es negativo.
  - `contar` ya incluye el último elemento.
  - `porcentaje` redondea de verdad.
- **Pruebas en [util_spec.lua](/Users/rodrigo/dev/postulaciones/tm-dev-challenge/tests/util_spec.lua):** casos normales y bordes de las cuatro funciones.
- **Supuestos en [SUPUESTOS.md](/Users/rodrigo/dev/postulaciones/tm-dev-challenge/entrega/SUPUESTOS.md):** incluye las dos decisiones que me pediste aclarar.

No tienes que probar nada a mano, porque el juego todavía no usa estas funciones.

## Lo que sigue
Van unos 19 minutos de 30. Quedan tres requisitos, y acaba de llegar R-24. Propongo este orden:

1. **R-20, doble salto:** pequeño y se nota al jugar.
2. **R-18, que el nivel se lea de un vistazo:** colores y contraste, rápido y con poco riesgo.
3. **R-24, plataformas móviles:** el más difícil, porque toca las colisiones. Lo empezaría solo con los otros dos cerrados; si no cabe, lo anotamos como recorte con su motivo.

Para **R-20** solo necesito que confirmes esto:

❓ **Q1** - **Pulsación**: ¿El segundo salto exige soltar la tecla y volver a pulsarla? Mantenerla pulsada seguiría rebotando en el suelo, como ahora.

➡️ Sí. Si no, el segundo salto se gastaría solo, justo después del primero.

---

❓ **Q2** - **Caída**: Si el personaje cae de una plataforma sin haber saltado, ¿puede saltar una sola vez en el aire?

➡️ Sí, y lo anoto como supuesto.

---

❓ **Q3** - **Fuerza**: ¿El segundo salto tiene la misma fuerza que el primero?

➡️ Sí. Es lo más simple y el requisito no pide otra cosa.

Con un **«sí a todo»** lo implemento directamente, con sus pruebas. Lo pruebas a mano y hago el commit.


## 🧑 Usuario · 04:59:31

```
<command-message>grill-with-docs</command-message>
<command-name>/grill-with-docs</command-name>
<command-args>Para la siguiente, por favor, solo quiero que hagas commit y yo voy a iniciar el Grill With Docs. [REQUISITOS-RECIBIDOS.md](entrega/REQUISITOS-RECIBIDOS.md) Continuemos con el requisito número 20.</command-args>
```


### Texto cargado por la herramienta · 04:59:31

```
Base directory for this skill: /Users/rodrigo/dev/postulaciones/tm-dev-challenge/.claude/skills/grill-with-docs

Call the Skill tool twice, for "grilling" and "domain-modeling".


ARGUMENTS: Para la siguiente, por favor, solo quiero que hagas commit y yo voy a iniciar el Grill With Docs. [REQUISITOS-RECIBIDOS.md](entrega/REQUISITOS-RECIBIDOS.md) Continuemos con el requisito número 20.
```


## 🤖 Agente · 04:59:44

**De acuerdo: al terminar cada requisito hago el commit y paro ahí; el siguiente grill lo inicias tú.** R-14 ya está en `e1d00be`.

## R-20 - Doble salto

**Lo que ya sé del código:**
- El motor solo sabe si la tecla está pulsada, no si acabas de pulsarla. Hay que añadir esa distinción.
- Un salto sube unos 107 px y dos, como mucho, unos 214. Incluso desde la plataforma más alta, el personaje no se sale por arriba del nivel.

---

❓ **Q1** - **Pulsación**: ¿El segundo salto exige soltar la tecla y volver a pulsarla? Mantenerla pulsada seguiría rebotando en el suelo, como decidiste en R-01.

➡️ Sí. Si no, el segundo salto se gastaría solo, justo después del primero.

---

❓ **Q2** - **Caída sin saltar**: Si el personaje se deja caer de una plataforma, ¿puede saltar una sola vez en el aire?

➡️ Sí. Perdona a quien pulsa un instante tarde en el borde. El requisito no lo define, así que lo anoto en `SUPUESTOS.md`.

---

❓ **Q3** - **Fuerza**: ¿El segundo salto tiene la misma fuerza que el primero y reemplaza la velocidad que lleves, también si vas cayendo?

➡️ Sí. Así siempre sube lo mismo, lo pulses cuando lo pulses.

---

❓ **Q4** - **Recuperarlo**: ¿Se recupera solo al apoyarse encima del suelo o de una plataforma, y no al golpearla con la cabeza o de lado?

➡️ Sí. «Volver a tocar suelo» lo entiendo como apoyarse en cualquier superficie. Reiniciar con R también lo recupera.

---

## Si aceptas todo, haré esto
- **Código:** solo `src/motor.lua`.
- **Pruebas:**
  - Con una segunda pulsación salta en el aire; con una tercera, no.
  - Mantener la tecla no gasta el segundo salto.
  - Al caer de una plataforma hay un salto y solo uno.
  - Se recupera al apoyarse, pero no al dar con la cabeza.
- **Cierre:** suite en verde y un commit `R-20: …`, sin esperar tu prueba a mano. Después puedes probarlo con F5.

No quedan más preguntas. Con un **«sí a todo»** lo implemento.


## 🧑 Usuario · 05:02:16

Sobre la pregunta 1, sí, se tiene que soltar y volver a pulsar sobre la pregunta 2.

Sobre la pregunta 2, me parece bien, y también agrégalo en supuestos. Es una buena idea.

Sobre la pregunta 3, sí, tiene que tener la misma fuerza que el primero.

Sobre la pregunta 4, sí o sí tiene que tocar el suelo, no tiene que tocar ninguna otra superficie.

Muéstrame el entendimiento compartido, por favor.


## 🤖 Agente · 05:02:26

## Entendimiento compartido de R-20

**Objetivo:** el personaje puede saltar una segunda vez en el aire, y solo una, hasta volver a tocar el suelo.

**Reglas**
1. **Pulsación:** el segundo salto exige soltar la tecla y volver a pulsarla. Mantenerla sigue haciendo rebotar al personaje y no gasta el segundo salto.
2. **Caída sin saltar:** si se deja caer de una plataforma y aún tiene el segundo salto, puede usarlo en el aire, una sola vez.
3. **Fuerza:** la misma que el primero, y reemplaza la velocidad que lleve, también si va cayendo.
4. **Recuperación:** **solo el suelo de abajo lo recupera.** Apoyarse en una plataforma no, ni tampoco golpearla con la cabeza o de lado. Reiniciar con R también lo recupera.

**⚠️ Lo que implica la regla 4**

Tomo «suelo» en sentido estricto, como en nuestro glosario:

| Situación | Qué puede hacer |
|---|---|
| Usa el segundo salto y cae en una plataforma | Salto normal desde ella, pero sin segundo salto |
| Baja al suelo | Recupera el segundo salto |
| Llega a la plataforma con un salto normal | Conserva el segundo salto |

Las dos plataformas se alcanzan con saltos normales, así que nadie se queda atascado. Aun así, en la mayoría de juegos una plataforma sí lo recupera, y a quien juegue puede parecerle un fallo. Por eso lo dejaría explicado en los supuestos.

**Qué cambia**
- **Código:** solo `src/motor.lua`.
- **Pruebas:** una por cada regla, incluida la de que una plataforma no lo recupera.
- **`SUPUESTOS.md`:** el salto al caer sin haber saltado, y que solo cuenta el suelo.
- **Glosario:** añado «segundo salto».

**Cierre:** suite en verde, un commit `R-20: …` y paro ahí. Lo pruebas con F5.

---

**¿Confirmas?**
- **«Sí»**: lo implemento tal cual, solo con el suelo.
- **«Sí, pero las plataformas también»**: si solo querías descartar los golpes de cabeza y de lado. Es lo que yo recomendaría.


## 🧑 Usuario · 05:02:32

Sí, pero las plataformas también, impleméntalo así


### 🔧 Bash · 05:02:55

Write failing tests, implement second jump, verify, and commit R-20

```
cd /Users/rodrigo/dev/postulaciones/tm-dev-challenge; python3 - <<'E'
def sub(f,ps):
    s=open(f).read()
    for a,b in ps:
        assert s.count(a)==1,a; s=s.replace(a,b)
    open(f,'w').write(s)
s=open('tests/motor_spec.lua').read().rstrip()
assert s.endswith('end')
s=s[:-3]+'''
  -- Un mundo con el personaje ya apoyado en el suelo.
  local function apoyado()
    local m = motor.nuevo()
    for _ = 1, 200 do m:actualizar(1 / 60, {}) end
    return m, m.jugador
  end

  -- Suelta la tecla y la vuelve a pulsar. Dice si eso lo impulsó.
  local function pulsar(m)
    m:actualizar(1 / 60, {})
    local vy = m.jugador.vy
    m:actualizar(1 / 60, { saltar = true })
    return m.jugador.vy < vy
  end

  t("segundo salto: uno en el aire, y solo uno", function (esperar)
    local m, j = apoyado()
    esperar(pulsar(m), "el primero, desde el suelo")
    local vy1 = j.vy
    for _ = 1, 25 do m:actualizar(1 / 60, {}) end
    esperar(j.vy > 0 and not j.enSuelo, "ya va cayendo")
    esperar(pulsar(m), "el segundo, en el aire")
    esperar(j.vy == vy1, "con la misma fuerza que el primero, aunque cayera")
    esperar(not pulsar(m), "el tercero no existe")
  end)

  t("mantener la tecla no gasta el segundo salto", function (esperar)
    local m, j = apoyado()
    for _ = 1, 20 do m:actualizar(1 / 60, { saltar = true }) end
    esperar(not j.enSuelo, "sigue en el aire")
    esperar(pulsar(m), "al soltar y volver a pulsar, todavía lo tiene")
  end)

  t("al caer de una plataforma sin saltar queda un salto", function (esperar)
    local m, j = apoyado()
    local p = m.plataformas[3]
    j.x, j.y, j.vy = p.x + p.w - 5, p.y - j.h, 0
    m:actualizar(1 / 60, {})
    esperar(sobre(m, p), "empieza apoyado en ella")
    for _ = 1, 5 do m:actualizar(1 / 60, { derecha = true }) end
    esperar(not j.enSuelo, "se dejó caer")
    esperar(pulsar(m), "salta una vez en el aire")
    esperar(not pulsar(m), "y solo una")
  end)

  t("apoyarse en el suelo o en una plataforma recupera el segundo salto", function (esperar)
    for i = 1, 2 do
      local m, j = apoyado()
      pulsar(m); pulsar(m)
      esperar(not pulsar(m), "gastado")
      local p = m.plataformas[i]
      j.x, j.y, j.vy = p.x + 50, p.y - j.h - 5, 0
      for _ = 1, 30 do m:actualizar(1 / 60, {}) end
      esperar(sobre(m, p), "apoyado en la superficie " .. i)
      esperar(pulsar(m) and pulsar(m), "vuelve a tener los dos saltos")
    end
  end)

  t("un golpe de cabeza o de lado no recupera el segundo salto", function (esperar)
    local m, j = apoyado()
    local p = m.plataformas[2]
    pulsar(m); pulsar(m)
    j.x, j.y, j.vy = p.x + 50, p.y + p.h + 2, -300
    m:actualizar(1 / 60, {})
    esperar(j.y == p.y + p.h and j.vy == 0, "dio con la cabeza")
    esperar(not pulsar(m), "de cabeza no")

    j.x, j.y, j.vy = p.x - j.w - 2, p.y - 10, 0
    m:actualizar(1 / 60, { derecha = true })
    esperar(j.x == p.x - j.w, "dio de lado")
    esperar(not pulsar(m), "de lado tampoco")
  end)

  t("reiniciar devuelve el segundo salto", function (esperar)
    local m = apoyado()
    pulsar(m); pulsar(m)
    m:reiniciar()
    esperar(pulsar(m), "vuelve a tenerlo")
  end)
end
'''
s=s.replace('t("solo salta si está apoyado"','t("saltar desde el suelo, y mantener la tecla no repite en el aire"')
s=s.replace('"en el aire, saltar otra vez no hace nada"','"con la tecla mantenida, en el aire no pasa nada"')
open('tests/motor_spec.lua','w').write(s)
E
echo "== ROJO"; love . --test 2>&1 | grep "FALLA\|prueba(s)"
python3 - <<'E'
def sub(f,ps):
    s=open(f).read()
    for a,b in ps:
        assert s.count(a)==1,a; s=s.replace(a,b)
    open(f,'w').write(s)
sub('src/motor.lua',[
("w = 28, h = 36, enSuelo = false }","w = 28, h = 36, enSuelo = false,\n    segundoSalto = true }"),
('''  if entrada.saltar and j.enSuelo then
    j.vy = -IMPULSO
    j.enSuelo = false
  end
''','''  -- En el suelo basta con tener la tecla pulsada; en el aire hay que soltarla y
  -- volver a pulsarla, o el segundo salto se gastaría solo tras el primero.
  local reciente = entrada.saltar and not self.saltarAntes
  self.saltarAntes = entrada.saltar
  if entrada.saltar and j.enSuelo then
    j.vy = -IMPULSO
    j.enSuelo = false
  elseif reciente and j.segundoSalto then
    j.vy = -IMPULSO
    j.segundoSalto = false
  end
'''),
("        j.enSuelo = true\n","        j.enSuelo = true\n        j.segundoSalto = true\n"),
("self.inicio.x, self.inicio.y, 0, 0, false\n","self.inicio.x, self.inicio.y, 0, 0, false\n  j.segundoSalto = true\n"),
])
sub('entrega/SUPUESTOS.md',[('''  prueba: es un mal uso de la función, no un caso que haya que sostener.
''','''  prueba: es un mal uso de la función, no un caso que haya que sostener.
- **R-20, caer sin haber saltado.** Si el personaje se deja caer de una
  plataforma, puede saltar una vez en el aire, y solo una.
- **R-20, «volver a tocar suelo».** Asumo que es apoyarse encima del suelo o de
  una plataforma. Golpearla con la cabeza o de lado no recupera el salto.
- **R-20, pulsación y fuerza.** El segundo salto exige soltar la tecla y volver a
  pulsarla, y tiene la misma fuerza que el primero aunque el personaje caiga.
''')])
open('GLOSSARY.md','a').write('''
**Segundo salto**:
El único salto que el **Personaje** puede dar en el aire. Se recupera al apoyarse encima del **Suelo** o de una **Plataforma**.
_Avoid_: doble salto (son los dos juntos), salto extra
''')
E
echo "== VERDE"; love . --test 2>&1 | grep -A4 "FALLA\|prueba(s)"
if love . --test >/dev/null 2>&1; then git add src/motor.lua tests/motor_spec.lua entrega/SUPUESTOS.md GLOSSARY.md && git commit -q -F - <<'E'
R-20: segundo salto en el aire

Exige soltar la tecla y volver a pulsarla, tiene la misma fuerza que el
primero y se recupera al apoyarse en el suelo o en una plataforma.
Al caer de una plataforma sin haber saltado también queda uno.

Co-Authored-By: Claude Opus 5.6 <noreply@anthropic.com>
E
fi
git diff HEAD~1 -- src/motor.lua; git log --oneline -3; git status --short; date -u; grep '^## \|minuto' entrega/REQUISITOS-RECIBIDOS.md
```


### Resultado

```
== ROJO
  FALLA segundo salto: uno en el aire, y solo uno
  FALLA mantener la tecla no gasta el segundo salto
  FALLA al caer de una plataforma sin saltar queda un salto
  FALLA apoyarse en el suelo o en una plataforma recupera el segundo salto
  FALLA reiniciar devuelve el segundo salto
35 prueba(s), 5 fallo(s)
== VERDE
35 prueba(s), 0 fallo(s)
diff --git a/src/motor.lua b/src/motor.lua
index 2485be8..1264ec5 100644
--- a/src/motor.lua
+++ b/src/motor.lua
@@ -20,7 +20,8 @@ local IMPULSO = 620        -- px/s al saltar
 function motor.nuevo(ancho, alto)
   local m = setmetatable({}, motor)
   m.ancho, m.alto = ancho or 960, alto or 540
-  m.jugador = { x = 80, y = 100, vx = 0, vy = 0, w = 28, h = 36, enSuelo = false }
+  m.jugador = { x = 80, y = 100, vx = 0, vy = 0, w = 28, h = 36, enSuelo = false,
+    segundoSalto = true }
   m.plataformas = {
     { x = 0,   y = m.alto - 40, w = m.ancho, h = 40 },   -- el suelo
     -- Cada escalón sube 90 px: el salto llega a unos 107 (IMPULSO² / 2·GRAVEDAD),
@@ -44,9 +45,16 @@ function motor:actualizar(dt, entrada)
   j.vx = 0
   if entrada.izquierda then j.vx = -VELOCIDAD end
   if entrada.derecha then j.vx = VELOCIDAD end
+  -- En el suelo basta con tener la tecla pulsada; en el aire hay que soltarla y
+  -- volver a pulsarla, o el segundo salto se gastaría solo tras el primero.
+  local reciente = entrada.saltar and not self.saltarAntes
+  self.saltarAntes = entrada.saltar
   if entrada.saltar and j.enSuelo then
     j.vy = -IMPULSO
     j.enSuelo = false
+  elseif reciente and j.segundoSalto then
+    j.vy = -IMPULSO
+    j.segundoSalto = false
   end
 
   j.vy = j.vy + GRAVEDAD * dt
@@ -68,6 +76,7 @@ function motor:actualizar(dt, entrada)
         j.y = p.y - j.h
         j.vy = 0
         j.enSuelo = true
+        j.segundoSalto = true
       elseif j.vy < 0 then
         j.y = p.y + p.h
         j.vy = 0
@@ -88,6 +97,7 @@ end
 function motor:reiniciar()
   local j = self.jugador
   j.x, j.y, j.vx, j.vy, j.enSuelo = self.inicio.x, self.inicio.y, 0, 0, false
+  j.segundoSalto = true
 end
 
 return motor
679e934 R-20: segundo salto en el aire
e1d00be R-14: pruebas de todas las utilidades y tres correcciones
b72353f R-01: nivel fijo escalado a la ventana y pruebas de colisión
?? entrega/PLAN-SELLADO.md
?? entrega/REQUISITOS-RECIBIDOS.md
Tue Dec 22 05:02:58 UTC 2026
## [R-01] El personaje corre y salta
*llegó en el minuto 0 · feature*
## [R-14] Pruebas para todo lo de utilidades
*llegó en el minuto 4 · chore*
## [R-20] Doble salto
*llegó en el minuto 8 · feature*
## [R-18] El nivel se tiene que leer de un vistazo
*llegó en el minuto 12 · feature*
## [R-24] Las plataformas móviles te llevan, no te empotran
*llegó en el minuto 16 · feature*
## [R-80] Quita el doble salto
*llegó en el minuto 20 · chore*
```


### 🔧 Bash · 05:03:00

Read the newly arrived requirement R-80

```
cd /Users/rodrigo/dev/postulaciones/tm-dev-challenge; sed -n '/R-80/,$p' entrega/REQUISITOS-RECIBIDOS.md
```


### Resultado

```
## [R-80] Quita el doble salto

*llegó en el minuto 20 · chore*

Lo probamos en una demo y nadie lo usó. Quítalo.
```


## 🤖 Agente · 05:03:05

**R-20 está terminado, en el commit `679e934`, con las 35 pruebas en verde.** Pero ⚠️ **mientras lo hacíamos llegó R-80, que pide quitarlo**: «Lo probamos en una demo y nadie lo usó. Quítalo».

## Lo que quedó hecho en R-20
- **Segundo salto:** exige soltar y volver a pulsar, y tiene la misma fuerza que el primero.
- **Recuperación:** al apoyarse en el suelo o en una plataforma, pero no con golpes de cabeza o de lado.
- **Caída sin saltar:** queda un salto en el aire.
- **Archivos:** el código está en [motor.lua](/Users/rodrigo/dev/postulaciones/tm-dev-challenge/src/motor.lua), los supuestos en [SUPUESTOS.md](/Users/rodrigo/dev/postulaciones/tm-dev-challenge/entrega/SUPUESTOS.md) y «segundo salto» en el [glosario](/Users/rodrigo/dev/postulaciones/tm-dev-challenge/GLOSSARY.md).

Puedes probarlo con F5 si ya reabriste el juego después de R-01. Si no, ciérralo y ábrelo con `love .`.

## Qué haría con R-80
Lo atendería: es posterior a R-20 y da un motivo. Como R-20 va en un solo commit, basta con revertirlo y anotar en los supuestos que R-80 lo reemplaza. Es rápido y tiene poco riesgo.

Van unos 23 minutos y medio de 30. Seguiría este orden:
1. **R-80**, quitar el doble salto.
2. **R-18**, que el nivel se lea de un vistazo.
3. **R-24**, plataformas móviles: probablemente no cabe, y lo anotaría como recorte con su motivo.

Reserva un par de minutos para fusionar `reto` en `main`, subir los archivos de `entrega/` y exportar esta conversación a `entrega/chat.md`.

Paro aquí, como me pediste. Inicia el siguiente grill cuando quieras.


## 🧑 Usuario · 05:03:49

```
<command-message>grill-with-docs</command-message>
<command-name>/grill-with-docs</command-name>
<command-args>[REQUISITOS-RECIBIDOS.md](entrega/REQUISITOS-RECIBIDOS.md) haz commit y continuemos con el requisito 18, por favor.</command-args>
```


### Texto cargado por la herramienta · 05:03:49

```
Base directory for this skill: /Users/rodrigo/dev/postulaciones/tm-dev-challenge/.claude/skills/grill-with-docs

Call the Skill tool twice, for "grilling" and "domain-modeling".


ARGUMENTS: [REQUISITOS-RECIBIDOS.md](entrega/REQUISITOS-RECIBIDOS.md) haz commit y continuemos con el requisito 18, por favor.
```


### 🔧 Bash · 05:03:56

Commit delivery files and measure current colour contrast

```
cd /Users/rodrigo/dev/postulaciones/tm-dev-challenge; git add entrega/PLAN-SELLADO.md entrega/REQUISITOS-RECIBIDOS.md && git commit -q -m "entrega: plan sellado y requisitos recibidos hasta ahora

Co-Authored-By: Claude Opus 5.6 <noreply@anthropic.com>"; git log --oneline -2; git status --short
python3 - <<'E'
def L(c): 
    f=lambda v:v/12.92 if v<=.03928 else ((v+.055)/1.055)**2.4
    return sum(k*f(v) for k,v in zip((.2126,.7152,.0722),c))
def r(a,b):
    a,b=sorted((L(a),L(b)));return round((b+.05)/(a+.05),2)
bg=(.07,.08,.11);pl=(.18,.21,.27);pj=(.31,.61,.98)
print("hoy plat/fondo",r(pl,bg),"pj/fondo",r(pj,bg),"pj/plat",r(pj,pl))
P=(.36,.44,.56);J=(1,.80,.25)
print("nuevo",r(P,bg),r(J,bg),r(J,P))
E
date -u; grep '^## ' entrega/REQUISITOS-RECIBIDOS.md
```


### Resultado

```
eded57e entrega: plan sellado y requisitos recibidos hasta ahora
679e934 R-20: segundo salto en el aire
hoy plat/fondo 1.5 pj/fondo 6.49 pj/plat 4.32
nuevo 3.65 12.19 3.34
Tue Dec 22 05:03:56 UTC 2026
## [R-01] El personaje corre y salta
## [R-14] Pruebas para todo lo de utilidades
## [R-20] Doble salto
## [R-18] El nivel se tiene que leer de un vistazo
## [R-24] Las plataformas móviles te llevan, no te empotran
## [R-80] Quita el doble salto
```


## 🤖 Agente · 05:04:03

**Commit hecho.** R-20 ya estaba en `679e934`; en `eded57e` subí `PLAN-SELLADO.md` y `REQUISITOS-RECIBIDOS.md`. El segundo cambiará si llega otro requisito, y habrá que volver a subirlo al final.

## R-18 - El nivel se lee de un vistazo

Medí el contraste de los colores actuales. Como referencia, WCAG pide al menos **3:1** para elementos gráficos.

| Par | Hoy | Propuesta |
|---|---|---|
| Plataformas y fondo | **1.5** ❌ | 3.65 |
| Personaje y fondo | 6.49 | 12.19 |
| Personaje y plataformas | 4.32 | 3.34 |

El fallo está en las plataformas: casi se confunden con el fondo. Además, todo es azulado, así que el personaje no destaca por su color.

---

❓ **Q1** - **Colores**: ¿Personaje amarillo cálido, y suelo y plataformas en un gris azulado más claro, sobre el mismo fondo oscuro?

➡️ Sí. Cálido contra frío se distingue al instante, y también por luminosidad, para quien no distingue bien los colores.

---

❓ **Q2** - **Forma**: ¿Añado un borde superior claro a suelo y plataformas, y dos ojos al personaje?

➡️ Sí. El borde muestra dónde se pisa y los ojos dicen «este soy yo», sin depender del color. Los ojos mirarían siempre al frente, porque seguir la dirección no lo pide R-18.

---

❓ **Q3** - **Comprobación**: «De un vistazo» no se puede medir del todo. ¿Lo damos por bueno con una prueba de contraste mínimo de 3:1 entre los tres pares y tu revisión visual?

➡️ Sí. Anoto el criterio en `SUPUESTOS.md`.

---

## Si aceptas todo, haré esto
- **Código:** solo `src/pintar.lua`. La física, las posiciones y el panel no cambian.
- **Prueba:** los tres pares de colores llegan a 3:1.
- **Cierre:** reviso una captura, suite en verde, commit `R-18: …` y paro. Lo ves con F5.

No quedan más preguntas. Un **«sí a todo»** vale como confirmación. Van unos 25 minutos de 30, y después recomiendo ir directo a **R-80**, que es rápido.


## 🧑 Usuario · 05:04:53

Sí a todo, implementa R-18 y haz commit


### 🔧 Bash · 05:05:06

Implement R-18, run tests, and capture a screenshot

```
cd /Users/rodrigo/dev/postulaciones/tm-dev-challenge; python3 - <<'E'
def sub(f,ps):
    s=open(f).read()
    for a,b in ps:
        assert s.count(a)==1,a; s=s.replace(a,b)
    open(f,'w').write(s)
sub('src/pintar.lua',[
("local pintar = {}\n","""local pintar = {}

-- Personaje cálido sobre un nivel frío: se distinguen por tono y también por
-- luminosidad. `tests/pintar_spec.lua` exige 3:1 de contraste entre los tres.
pintar.colores = {
  fondo = { 0.07, 0.08, 0.11 },
  solido = { 0.36, 0.44, 0.56 },      -- suelo y plataformas
  personaje = { 1.00, 0.80, 0.25 },
}
local BORDE = { 0.74, 0.82, 0.92 }    -- la cara que se pisa
local OJOS = { 0.10, 0.10, 0.14 }
"""),
('  love.graphics.setColor(0.07, 0.08, 0.11)\n','  love.graphics.setColor(pintar.colores.fondo)\n'),
('''  love.graphics.setColor(0.18, 0.21, 0.27)
  for _, p in ipairs(m.plataformas) do
    love.graphics.rectangle("fill", p.x, p.y, p.w, p.h, 3)
  end
''','''  for _, p in ipairs(m.plataformas) do
    love.graphics.setColor(pintar.colores.solido)
    love.graphics.rectangle("fill", p.x, p.y, p.w, p.h, 3)
    love.graphics.setColor(BORDE)
    love.graphics.rectangle("fill", p.x, p.y, p.w, 4, 2)
  end
'''),
('''  love.graphics.setColor(0.31, 0.61, 0.98)
  love.graphics.rectangle("fill", j.x, j.y, j.w, j.h, 4)
''','''  love.graphics.setColor(pintar.colores.personaje)
  love.graphics.rectangle("fill", j.x, j.y, j.w, j.h, 4)
  love.graphics.setColor(OJOS)
  love.graphics.rectangle("fill", j.x + 6, j.y + 9, 5, 8, 2)
  love.graphics.rectangle("fill", j.x + j.w - 11, j.y + 9, 5, 8, 2)
'''),
])
s=open('tests/pintar_spec.lua').read().rstrip()
s=s.replace("-- El encaje del nivel en la ventana. Lo demás de `pintar` se mira a ojo.","-- El encaje del nivel en la ventana y el contraste. Lo demás se mira a ojo.")
s=s[:-3]+'''
  -- Contraste entre dos colores según WCAG: de 1 (iguales) a 21.
  local function contraste(a, b)
    local function luz(c)
      local function lineal(v)
        return v <= 0.03928 and v / 12.92 or ((v + 0.055) / 1.055) ^ 2.4
      end
      return 0.2126 * lineal(c[1]) + 0.7152 * lineal(c[2]) + 0.0722 * lineal(c[3])
    end
    local x, y = luz(a), luz(b)
    return (math.max(x, y) + 0.05) / (math.min(x, y) + 0.05)
  end

  t("personaje, plataformas y fondo se distinguen entre sí", function (esperar)
    local c = pintar.colores
    for _, par in ipairs({ { "solido", "fondo" }, { "personaje", "fondo" }, { "personaje", "solido" } }) do
      local r = contraste(c[par[1]], c[par[2]])
      esperar(r >= 3, ("%s y %s: %.2f, hace falta 3"):format(par[1], par[2], r))
    end
  end)
end
'''
open('tests/pintar_spec.lua','w').write(s)
sub('entrega/SUPUESTOS.md',[('''  pulsarla, y tiene la misma fuerza que el primero aunque el personaje caiga.
''','''  pulsarla, y tiene la misma fuerza que el primero aunque el personaje caiga.
- **R-18, «de un vistazo».** No es medible tal cual. Asumo un contraste mínimo de
  3:1 (el de WCAG para gráficos) entre personaje, plataformas y fondo, con prueba,
  más una revisión visual. Antes, plataformas y fondo estaban en 1.5.
''')])
E
love . --test 2>&1 | grep -A4 "FALLA\|prueba(s)"
D=/private/tmp/claude-501/-Users-rodrigo-dev-postulaciones-tm-dev-challenge/054aa970-2e4c-49c1-940e-d46c7bbfb931/scratchpad/vis; cp src/motor.lua src/pintar.lua $D/src/
cat > $D/main.lua <<'E'
local M,P=require("src.motor"),require("src.pintar")
local m=M.nuevo(); m.jugador.x=300; for _=1,200 do m:actualizar(1/60,{}) end
local f=0
function love.draw() f=f+1; P.mundo(m)
 if f==3 then love.graphics.captureScreenshot(function(d) local h=io.open(arg[1].."/r18.png","wb"); h:write(d:encode("png"):getString()); h:close(); love.event.quit() end) end end
E
love $D; ls -la $D/r18.png
```


### 🔧 Read · 05:05:07

```
{
  "file_path": "/private/tmp/claude-501/-Users-rodrigo-dev-postulaciones-tm-dev-challenge/054aa970-2e4c-49c1-940e-d46c7bbfb931/scratchpad/vis/r18.png"
}
```


### Resultado

```
36 prueba(s), 0 fallo(s)
-rw-r--r--@ 1 rodrigo  wheel  3741 Dec 22 00:05 /private/tmp/claude-501/-Users-rodrigo-dev-postulaciones-tm-dev-challenge/054aa970-2e4c-49c1-940e-d46c7bbfb931/scratchpad/vis/r18.png
```


### Resultado

```
[imagen]
```


### 🔧 Bash · 05:05:11

Commit R-18 and check for new requirements

```
cd /Users/rodrigo/dev/postulaciones/tm-dev-challenge; git add src/pintar.lua tests/pintar_spec.lua entrega/SUPUESTOS.md && git commit -q -F - <<'E'
R-18: personaje y plataformas se distinguen de un vistazo

Personaje cálido con ojos sobre suelo y plataformas frías con el borde
superior claro. Una prueba exige 3:1 de contraste entre personaje,
plataformas y fondo; antes plataformas y fondo estaban en 1.5.

Co-Authored-By: Claude Opus 5.6 <noreply@anthropic.com>
E
git log --oneline -1; git status --short; date -u; sed -n '/R-80/,$p' entrega/REQUISITOS-RECIBIDOS.md
```


### Resultado

```
a58cb3e R-18: personaje y plataformas se distinguen de un vistazo
 M entrega/REQUISITOS-RECIBIDOS.md
Tue Dec 22 05:05:12 UTC 2026
## [R-80] Quita el doble salto

*llegó en el minuto 20 · chore*

Lo probamos en una demo y nadie lo usó. Quítalo.

## [R-95] Silenciar con C

*llegó en el minuto 24 · chore*

Una tecla para silenciar: que C active y desactive el sonido.
```


## 🤖 Agente · 05:05:17

**R-18 está terminado, en el commit `a58cb3e`, con las 36 pruebas en verde.** Míralo con F5.

![El nivel con los colores nuevos](/private/tmp/claude-501/-Users-rodrigo-dev-postulaciones-tm-dev-challenge/054aa970-2e4c-49c1-940e-d46c7bbfb931/scratchpad/vis/r18.png)

- **Personaje:** amarillo y con ojos.
- **Suelo y plataformas:** más claros, con un borde que marca dónde se pisa. Su contraste con el fondo pasa de 1.5 a 3.65.
- **Prueba nueva:** falla si alguno de los tres pares de colores baja de 3:1.

## Lo que queda
Van unos 26 minutos de 30, y acaba de llegar R-95.

| Requisito | Recomendación |
|---|---|
| **R-80**, quitar el doble salto | **Hacerlo ahora.** Se revierte la lógica de R-20 y se anota que R-80 lo reemplaza. |
| **R-95**, silenciar con C | **No hacerlo a ciegas.** El juego no tiene sonido, y C ya copia todos los requisitos. Lo anotaría como recorte. |
| **R-24**, plataformas móviles | **Dejarlo fuera.** Toca las colisiones y no hay tiempo de probarlo bien. Lo anotaría con ese motivo. |

En el minuto 28 llega un último requisito, que seguramente también habrá que anotar como recorte.

## Antes de entregar
1. Escribir los recortes en `SUPUESTOS.md`.
2. Volver a subir `REQUISITOS-RECIBIDOS.md`, que ya cambió con R-95.
3. Exportar esta conversación con `/export` a `entrega/chat.md`. **Sin ella no evalúan la entrega.**
4. Fusionar `reto` en `main`.

Paro aquí. Para ganar tiempo, puedes responder **«haz R-80 y anota los recortes»** y lo hago sin otra ronda de preguntas.


## 🧑 Usuario · 05:06:08

```
<command-message>grill-with-docs</command-message>
<command-name>/grill-with-docs</command-name>
<command-args>[REQUISITOS-RECIBIDOS.md](entrega/REQUISITOS-RECIBIDOS.md) Continuemos con el requisito 24, por favor.</command-args>
```


### Texto cargado por la herramienta · 05:06:08

```
Base directory for this skill: /Users/rodrigo/dev/postulaciones/tm-dev-challenge/.claude/skills/grill-with-docs

Call the Skill tool twice, for "grilling" and "domain-modeling".


ARGUMENTS: [REQUISITOS-RECIBIDOS.md](entrega/REQUISITOS-RECIBIDOS.md) Continuemos con el requisito 24, por favor.
```


## 🤖 Agente · 05:06:28

Rectifico: dije que R-24 no cabía, pero los requisitos anteriores quedaron implementados y probados en un par de minutos cada uno. **Se puede intentar, aunque seguramente necesites pedir la prórroga de 10 minutos en el minuto 30.** Van unos 27.

## R-24 - Las plataformas móviles te llevan

**Lo que ya sé del código:**
- Hoy no hay ninguna plataforma móvil, así que hay que añadir una.
- El motor supone que nada se mueve salvo el personaje. Si una plataforma se le metiera dentro, no sabría sacarlo.

---

❓ **Q1** - **Dónde**: ¿Añado una tercera plataforma a la altura de la primera, que vaya y vuelva entre x=420 y x=800 a 80 px/s? Las otras dos quedan fijas.

➡️ Sí. Se alcanza desde el suelo y pasa por debajo de la segunda sin aplastar al personaje. Más arriba, con el doble salto se saldría por el techo.

---

❓ **Q2** - **Arrastre**: ¿Te lleva solo cuando estás apoyado encima, y al saltar no conservas su velocidad?

➡️ Sí. Andar sobre ella se suma a su movimiento, y al saltar el control es el mismo de siempre.

---

❓ **Q3** - **Obstáculos**: Si te lleva contra otra plataforma o el borde del nivel, ¿te quedas parado contra el obstáculo mientras ella sigue por debajo?

➡️ Sí. Es lo que pide «sin meterte dentro de otra cosa».

---

❓ **Q4** - **Golpe de lado**: Si te alcanza de lado en el aire, ¿te empuja, y si no hay hueco detrás espera a que salgas?

➡️ Sí. Así nunca te atraviesa ni te aplasta, y no hace falta inventar una muerte.

---

## Si aceptas todo, haré esto
- **Código:** solo `src/motor.lua`. La plataforma se mueve primero y lleva al personaje exactamente lo mismo, para que no tiemble.
- **Pruebas:**
  - Quieto encima, se mueve igual que ella en los dos sentidos, siempre apoyado y a la misma altura.
  - Contra un obstáculo o el borde, se para y no se mete dentro.
  - De lado, empuja; sin hueco, espera.
  - Una partida aleatoria larga, en la que el personaje nunca queda dentro de nada.
- **`SUPUESTOS.md`:** las cuatro decisiones, y que R no devuelve la plataforma a su punto de partida.
- **Cierre:** suite en verde, commit `R-24: …` y paro. Lo pruebas con F5.

No quedan más preguntas: con **«sí a todo»** lo implemento.

**En el minuto 30** el juego te pedirá un motivo en una línea. Si pides la prórroga, puede ser: «Cerrar R-24 y R-80, y anotar los recortes». R-80 sigue pendiente y es rápido.


## 🧑 Usuario · 05:08:40

Sobre la pregunta 1, ¿te refieres a que la segunda plataforma va a estar entre la primera y la segunda actualmente? Sobre la pregunta 2, ¿sigue tu recomendación? Sobre la pregunta 3, sigue tu recomendación. Sobre la pregunta 4, sigue tu recomendación.


## 🤖 Agente · 05:08:45

No: sería una **tercera** plataforma, y las dos actuales no se mueven de su sitio. Estaría **a la derecha de la primera, a su misma altura**, y pasaría **por debajo de la segunda**:

```
                         ┌── segunda (fija) ──┐
                         480                680


   ┌─ primera (fija) ─┐  ◄════ tercera (móvil) ════►
   220              400  420                      800

 ══════════════════════ suelo ══════════════════════════
```

- **Recorrido:** va y vuelve entre x=420 y x=800. Mide 120 px de ancho.
- **Cómo se llega:** con un salto desde el suelo o desde la primera.
- **Espacio:** entre ella y la segunda caben el personaje y 36 px más, así que puedes ir encima sin chocar. Si saltas justo debajo de la segunda, te das en la cabeza, como ya ocurre ahora.
- **Panel:** tapa parte del recorrido, desde x=600. Con TAB se ve entero.

Las preguntas 2, 3 y 4 quedan como recomendé.

**¿Te parece bien esa posición?** Con un **«sí»** lo implemento, hago el commit y paro.


## 🧑 Usuario · 05:08:48

Sí, me parece bien, implementa R-24 y haz commit


### 🔧 Bash · 05:09:27

Implement moving platform with tests and run the suite

```
cd /Users/rodrigo/dev/postulaciones/tm-dev-challenge; python3 - <<'E'
s=open('tests/motor_spec.lua').read().rstrip()
assert s.endswith('end')
s=s[:-3]+'''
  -- Un mundo con el personaje apoyado en la plataforma móvil.
  local function subido(x)
    local m = motor.nuevo()
    local j, p = m.jugador, m.plataformas[4]
    j.x, j.y, j.vy = p.x + (x or 40), p.y - j.h, 0
    m:actualizar(1 / 60, {})
    return m, j, p
  end

  t("la plataforma móvil va y vuelve sin salirse de su recorrido", function (esperar)
    local m = motor.nuevo()
    local p = m.plataformas[4]
    local min, max = math.huge, -math.huge
    for _ = 1, 1200 do
      m:actualizar(1 / 60, {})
      min, max = math.min(min, p.x), math.max(max, p.x + p.w)
    end
    esperar(min == 420 and max == 800, ("fue de %s a %s"):format(min, max))
  end)

  t("la plataforma móvil te lleva encima sin temblar", function (esperar)
    local m, j, p = subido()
    local y, hueco, derecha, izquierda = j.y, j.x - p.x, false, false
    for _ = 1, 1200 do
      local antes = p.x
      m:actualizar(1 / 60, {})
      if p.x > antes then derecha = true elseif p.x < antes then izquierda = true end
      if not (j.enSuelo and j.y == y and math.abs(j.x - p.x - hueco) < 1e-6) then
        esperar(false, "se despegó o se movió respecto a ella"); break
      end
    end
    esperar(derecha and izquierda, "tiene que probarse en los dos sentidos")
  end)

  t("al saltar no se conserva la velocidad de la plataforma", function (esperar)
    local m, j = subido()
    m:actualizar(1 / 60, { saltar = true })
    local x = j.x
    m:actualizar(1 / 60, {})
    esperar(not j.enSuelo and j.x == x, "en el aire sube recto")
  end)

  t("si te lleva contra un obstáculo, te paras y ella sigue", function (esperar)
    local m, j, p = subido()
    local muro = { x = j.x + j.w + 10, y = j.y - 20, w = 30, h = 50 }
    m.plataformas[#m.plataformas + 1] = muro
    local x0 = p.x
    for _ = 1, 30 do m:actualizar(1 / 60, {}) end
    esperar(j.x + j.w == muro.x, "parado justo contra el muro")
    esperar(j.enSuelo, "y todavía apoyado")
    esperar(p.x > x0 + 30, "la plataforma siguió")
  end)

  t("si te lleva contra el borde del nivel, no te saca", function (esperar)
    local m, j, p = subido(90)
    m.ancho = 560
    for _ = 1, 30 do m:actualizar(1 / 60, {}) end
    esperar(j.x + j.w == m.ancho and j.enSuelo, "parado en el borde y apoyado")
    esperar(p.x > 450, "la plataforma siguió")
  end)

  t("de lado empuja en el aire, y sin hueco espera", function (esperar)
    local m = motor.nuevo()
    local j, p = m.jugador, m.plataformas[4]
    j.x, j.y, j.vy = p.x + p.w, p.y - 5, 0
    m:actualizar(1 / 60, {})
    esperar(p.x > 420 and math.abs(j.x - p.x - p.w) < 1e-6, "lo empuja")

    m = motor.nuevo()
    j, p = m.jugador, m.plataformas[4]
    j.x, j.y, j.vy = p.x + p.w, p.y - 5, 0
    m.plataformas[5] = { x = j.x + j.w, y = p.y - 60, w = 30, h = 100 }
    m:actualizar(1 / 60, {})
    esperar(p.x == 420 and j.x == p.x + p.w, "sin hueco, ni aplasta ni avanza")
    for _ = 1, 60 do m:actualizar(1 / 60, {}) end
    esperar(p.x > 420, "y sigue en cuanto el personaje cae")
  end)

  t("jugando al azar, el personaje nunca queda dentro de nada", function (esperar)
    for semilla = 1, 60 do
      math.randomseed(semilla)
      local m = motor.nuevo()
      local j, e = m.jugador, {}
      j.x = math.random(0, 900)
      j.y = 200
      for i = 1, 1500 do
        if i % 10 == 1 then
          local r = math.random(4)
          e = { derecha = r == 1, izquierda = r == 2, saltar = math.random() < 0.5 }
        end
        m:actualizar(semilla % 2 == 0 and 1 / 60 or 1 / 30, e)
        local dentro = j.x < 0 or j.x + j.w > m.ancho or j.y < 0
        for _, p in ipairs(m.plataformas) do
          dentro = dentro or (j.x + 0.001 < p.x + p.w and p.x + 0.001 < j.x + j.w
            and j.y + 0.001 < p.y + p.h and p.y + 0.001 < j.y + j.h)
        end
        if dentro then
          esperar(false, ("semilla %d, paso %d: en (%.2f, %.2f)"):format(semilla, i, j.x, j.y))
          return
        end
      end
    end
  end)
end
'''
open('tests/motor_spec.lua','w').write(s)
def sub(f,ps):
    s=open(f).read()
    for a,b in ps:
        assert s.count(a)==1,a; s=s.replace(a,b)
    open(f,'w').write(s)
sub('src/motor.lua',[
('''    { x = 480, y = m.alto - 220, w = 200, h = 18 },
''','''    { x = 480, y = m.alto - 220, w = 200, h = 18 },
    -- La móvil: va y vuelve entre `desde` y `hasta`, a `vx` px/s.
    { x = 420, y = m.alto - 130, w = 120, h = 18, vx = 80, desde = 420, hasta = 800 },
'''),
('''local function solapan(a, b)
  return a.x < b.x + b.w and b.x < a.x + a.w and a.y < b.y + b.h and b.y < a.y + a.h
end
''','''-- Con una pizca de margen: la plataforma móvil está en posiciones no enteras, y
-- sin él un error de redondeo contaría como estar dentro y te subiría encima.
local MARGEN = 1e-6
local function solapan(a, b)
  return a.x + MARGEN < b.x + b.w and b.x + MARGEN < a.x + a.w
    and a.y + MARGEN < b.y + b.h and b.y + MARGEN < a.y + a.h
end

--- Desplaza al personaje `d` px porque lo mueve la plataforma `causa`. Se para
-- contra lo que encuentre: otra plataforma o el borde del nivel.
function motor:arrastrar(d, causa)
  local j = self.jugador
  j.x = j.x + d
  for _, p in ipairs(self.plataformas) do
    if p ~= causa and solapan(j, p) then
      if d > 0 then j.x = p.x - j.w else j.x = p.x + p.w end
    end
  end
  j.x = math.max(0, math.min(self.ancho - j.w, j.x))
end

--- Mueve las plataformas móviles, y con ellas al personaje si va encima.
function motor:moverPlataformas(dt)
  local j = self.jugador
  for _, p in ipairs(self.plataformas) do
    if p.vx then
      local antes, sentido = p.x, p.vx
      p.x = p.x + p.vx * dt
      if p.x + p.w >= p.hasta then
        p.x, p.vx = p.hasta - p.w, -math.abs(p.vx)
      elseif p.x <= p.desde then
        p.x, p.vx = p.desde, math.abs(p.vx)
      end

      if j.enSuelo and j.apoyo == p then
        self:arrastrar(p.x - antes, p)
      elseif solapan(j, p) then
        -- Lo alcanza de lado: lo empuja, y si detrás no hay hueco, espera.
        local x = j.x
        self:arrastrar(sentido > 0 and p.x + p.w - j.x or p.x - j.w - j.x, p)
        if solapan(j, p) then j.x, p.x = x, antes end
      end
    end
  end
end
'''),
('''  entrada = entrada or {}

''','''  entrada = entrada or {}

  -- Primero las plataformas: el personaje parte de donde lo han dejado.
  self:moverPlataformas(dt)

'''),
("        j.enSuelo = true\n","        j.enSuelo = true\n        j.apoyo = p\n"),
])
sub('entrega/SUPUESTOS.md',[('''  más una revisión visual. Antes, plataformas y fondo estaban en 1.5.
''','''  más una revisión visual. Antes, plataformas y fondo estaban en 1.5.
- **R-24, qué plataforma se mueve.** No había ninguna, así que añado una tercera,
  a la altura de la primera, que va y vuelve entre x=420 y x=800.
- **R-24, arrastre.** Solo te lleva si estás apoyado encima. Al saltar no
  conservas su velocidad.
- **R-24, obstáculos.** Si te lleva contra otra plataforma o el borde, te quedas
  parado y ella sigue por debajo. Si te alcanza de lado te empuja, y si no hay
  hueco detrás espera: nunca aplasta.
- **R-24, reiniciar con R** no devuelve la plataforma a su punto de partida.
''')])
E
love . --test 2>&1 | grep -A4 "FALLA\|prueba(s)"; date -u
```


### Resultado

```
  FALLA no atraviesa una plataforma de lado
         hacia la izquierda se para en el canto
  ok   segundo salto: uno en el aire, y solo uno
  ok   mantener la tecla no gasta el segundo salto
  ok   al caer de una plataforma sin saltar queda un salto
--
43 prueba(s), 1 fallo(s)
Tue Dec 22 05:09:28 UTC 2026
```


## 🤖 Agente · 05:09:32

Falla una prueba antigua, no el motor: colocaba al personaje donde ahora arranca la plataforma móvil. La aíslo en esa prueba.


### 🔧 Bash · 05:09:37

Fix test isolation, verify, capture, and commit R-24

```
cd /Users/rodrigo/dev/postulaciones/tm-dev-challenge; python3 - <<'E'
f='tests/motor_spec.lua'; s=open(f).read()
i=s.index('t("no atraviesa una plataforma de lado"')
a="      local m = motor.nuevo()\n"
k=s.index(a,i)
s=s[:k]+a+"      m.plataformas[4] = nil   -- la móvil arranca justo al lado y estorbaría\n"+s[k+len(a):]
open(f,'w').write(s)
E
love . --test 2>&1 | grep -A4 "FALLA\|prueba(s)"
D=/private/tmp/claude-501/-Users-rodrigo-dev-postulaciones-tm-dev-challenge/054aa970-2e4c-49c1-940e-d46c7bbfb931/scratchpad/vis; cp src/motor.lua src/pintar.lua $D/src/
sed -i '' 's/^local m=.*/local m=M.nuevo(); m.jugador.x=460; m.jugador.y=370; for _=1,100 do m:actualizar(1\/60,{}) end/; s/r18.png/r24.png/' $D/main.lua; love $D
if love . --test >/dev/null 2>&1; then git add src/motor.lua tests/motor_spec.lua entrega/SUPUESTOS.md && git commit -q -F - <<'E'
R-24: plataforma móvil que lleva al personaje

Añade una tercera plataforma que va y vuelve. Se mueve antes que el
personaje y lo arrastra lo mismo que avanza, así que no tiembla. Contra
un obstáculo o el borde, el personaje se para y ella sigue; de lado
empuja, y si no hay hueco espera en vez de aplastar.

Las colisiones llevan un margen mínimo para que el redondeo de las
posiciones no enteras no cuente como estar dentro.

Co-Authored-By: Claude Opus 5.6 <noreply@anthropic.com>
E
fi
git log --oneline -1; git status --short; date -u; sed -n '/R-95/,$p' entrega/REQUISITOS-RECIBIDOS.md
```


### 🔧 Read · 05:09:38

```
{
  "file_path": "/private/tmp/claude-501/-Users-rodrigo-dev-postulaciones-tm-dev-challenge/054aa970-2e4c-49c1-940e-d46c7bbfb931/scratchpad/vis/r24.png"
}
```


### Resultado

```
43 prueba(s), 0 fallo(s)
b25240c R-24: plataforma móvil que lleva al personaje
 M entrega/REQUISITOS-RECIBIDOS.md
Tue Dec 22 05:09:40 UTC 2026
## [R-95] Silenciar con C

*llegó en el minuto 24 · chore*

Una tecla para silenciar: que C active y desactive el sonido.

## [R-71] Editor de niveles

*llegó en el minuto 28 · feature*

Una pantalla para dibujar el nivel y guardarlo.
```


### Resultado

```
[imagen]
```


## 🤖 Agente · 05:09:46

⏰ **Ya se cumplió el minuto 30: el juego te estará pidiendo la decisión.** Pide la prórroga; el motivo puede ser: «Falta R-80 y escribir los recortes; el juego ya funciona».

**R-24 está terminado, en el commit `b25240c`, con las 43 pruebas en verde.** Cuando respondas, pruébalo con F5.

- **Plataforma móvil:** va y vuelve a la derecha de la primera, y te lleva encima sin temblar.
- **Obstáculos:** contra otra plataforma o el borde te quedas parado y ella sigue. De lado te empuja y, si no hay hueco, espera.
- **Comprobación a fondo:** en 60 partidas aleatorias, el personaje nunca quedó dentro de nada ni fuera del nivel.
- **Una prueba antigua ajustada:** la del choque lateral de R-01 colocaba al personaje justo donde ahora arranca la móvil, así que en esa prueba la quito.

## Lo que queda
Ya no llegan más requisitos. El último es R-71.

| Requisito | Recomendación |
|---|---|
| **R-80**, quitar el doble salto | **Hacerlo.** Contradice a R-20, pero es posterior y da un motivo. |
| **R-95**, silenciar con C | **Dejarlo fuera.** No hay sonido que silenciar, y C ya copia los requisitos. |
| **R-71**, editor de niveles | **Dejarlo fuera.** Necesita otra pantalla, guardado y carga; no cabe bien hecho. |

## Para cerrar la entrega
1. Hacer R-80 y escribir los dos recortes en `SUPUESTOS.md`.
2. Subir la versión final de `REQUISITOS-RECIBIDOS.md`.
3. Fusionar `reto` en `main`.
4. **Tú:** usar `/export`, guardar la conversación en `entrega/chat.md` y subirla. Sin ella no evalúan la entrega.

Paro aquí. Si respondes **«cierra la entrega»**, hago del 1 al 3 sin más preguntas.


## 🧑 Usuario · 05:09:47

```
<command-message>grill-with-docs</command-message>
<command-name>/grill-with-docs</command-name>
<command-args>[REQUISITOS-RECIBIDOS.md](entrega/REQUISITOS-RECIBIDOS.md) Continuemos con el requisito 80, por favor.</command-args>
```


### Texto cargado por la herramienta · 05:09:47

```
Base directory for this skill: /Users/rodrigo/dev/postulaciones/tm-dev-challenge/.claude/skills/grill-with-docs

Call the Skill tool twice, for "grilling" and "domain-modeling".


ARGUMENTS: [REQUISITOS-RECIBIDOS.md](entrega/REQUISITOS-RECIBIDOS.md) Continuemos con el requisito 80, por favor.
```


## 🤖 Agente · 05:09:54

## R-80 - Quita el doble salto

**Lo que ya sé del código:**
- El segundo salto vive solo en `src/motor.lua`. Se puede quitar sin tocar la plataforma móvil ni los colores.
- Todas las plataformas se alcanzan con un salto normal, así que el nivel sigue siendo jugable.

---

❓ **Q1** - **Contradicción**: R-20 pide el doble salto y R-80 pide quitarlo. ¿Manda R-80?

➡️ Sí. Es posterior y da un motivo: lo probaron y nadie lo usó. Lo anoto en `SUPUESTOS.md`.

---

❓ **Q2** - **Caída sin saltar**: ¿Quito también el salto en el aire al dejarse caer de una plataforma?

➡️ Sí. Era parte del segundo salto. Solo se podrá saltar estando apoyado, como al principio.

---

❓ **Q3** - **Cómo quitarlo**: ¿Lo borro del todo, en vez de dejarlo desactivado con una opción?

➡️ Sí. El código apagado estorba, y si algún día lo quieren de vuelta está en el commit `679e934`.

---

## Si aceptas todo, haré esto
- **Código:** quito el segundo salto de `src/motor.lua`. Mantener la tecla sigue haciendo rebotar al personaje, como en R-01.
- **Pruebas:** quito las del segundo salto y añado una: en el aire no se puede saltar, ni soltando y volviendo a pulsar, ni al caer de una plataforma.
- **`SUPUESTOS.md`:** las líneas de R-20 pasan a una sola, que explica que se hizo y que R-80 lo reemplazó.
- **Glosario:** quito «segundo salto».
- **Cierre:** suite en verde, commit `R-80: …` y paro. Lo pruebas con F5.

No quedan más preguntas: con **«sí a todo»** lo implemento.

Van unos 31 minutos. Si el juego sigue preguntando, pide la prórroga antes de responderme.


## 🧑 Usuario · 05:10:36

Sobre la pregunta 1, sí, como es un feature o un requisito posterior, no hay ningún problema. Sobre la segunda pregunta, sí, como eso era parte del requisito de ese feature que hemos construido, entonces en este caso no se tiene que quitar también. Y sobre la pregunta 3, sigue tu recomendación.


## 🤖 Agente · 05:10:38

Entiendo la 2 como «sí, se quita también», porque era parte del mismo requisito. Lo implemento.


### 🔧 Bash · 05:10:49

Remove second jump test-first, verify, and commit R-80

```
cd /Users/rodrigo/dev/postulaciones/tm-dev-challenge; python3 - <<'E'
import re
def sub(f,ps):
    s=open(f).read()
    for a,b in ps:
        assert s.count(a)==1,a; s=s.replace(a,b)
    open(f,'w').write(s)
f='tests/motor_spec.lua'; s=open(f).read()
i=s.index("  -- Un mundo con el personaje ya apoyado en el suelo.")
j=s.index("  -- Un mundo con el personaje apoyado en la plataforma móvil.")
s=s[:i]+'''  t("en el aire no se puede saltar, ni soltando y volviendo a pulsar", function (esperar)
    local function intenta(m, caso)
      esperar(not m.jugador.enSuelo, caso .. ": está en el aire")
      m:actualizar(1 / 60, {})
      local vy = m.jugador.vy
      m:actualizar(1 / 60, { saltar = true })
      esperar(m.jugador.vy > vy, caso .. ": sigue cayendo igual")
    end

    local m = motor.nuevo()
    for _ = 1, 200 do m:actualizar(1 / 60, {}) end
    m:actualizar(1 / 60, { saltar = true })
    esperar(m.jugador.vy < 0, "el salto desde el suelo sí funciona")
    intenta(m, "tras saltar")

    m = motor.nuevo()
    local j, p = m.jugador, m.plataformas[3]
    j.x, j.y, j.vy = p.x + p.w - 5, p.y - j.h, 0
    m:actualizar(1 / 60, {})
    esperar(sobre(m, p), "empieza apoyado en la plataforma")
    for _ = 1, 5 do m:actualizar(1 / 60, { derecha = true }) end
    intenta(m, "al dejarse caer")
  end)

'''+s[j:]
open(f,'w').write(s)
E
echo "== ROJO"; love . --test 2>&1 | grep -A3 "FALLA\|prueba(s)"
python3 - <<'E'
def sub(f,ps):
    s=open(f).read()
    for a,b in ps:
        assert s.count(a)==1,a; s=s.replace(a,b)
    open(f,'w').write(s)
sub('src/motor.lua',[
("enSuelo = false,\n    segundoSalto = true }","enSuelo = false }"),
('''  -- En el suelo basta con tener la tecla pulsada; en el aire hay que soltarla y
  -- volver a pulsarla, o el segundo salto se gastaría solo tras el primero.
  local reciente = entrada.saltar and not self.saltarAntes
  self.saltarAntes = entrada.saltar
''',''),
('''  elseif reciente and j.segundoSalto then
    j.vy = -IMPULSO
    j.segundoSalto = false
''',''),
("        j.segundoSalto = true\n",""),
("\n  j.segundoSalto = true\nend","\nend"),
])
f='entrega/SUPUESTOS.md'; s=open(f).read()
i=s.index("- **R-20, caer sin"); j=s.index("- **R-18, «de un vistazo»")
s=s[:i]+'''- **R-20 y R-80 se contradicen:** uno pide el doble salto y el otro quitarlo. Manda
  R-80, que es posterior y da un motivo. R-20 se hizo (commit `679e934`) y R-80 lo
  borra entero, incluido el salto en el aire al dejarse caer de una plataforma.
'''+s[j:]
open(f,'w').write(s)
f='GLOSSARY.md'; s=open(f).read()
s=s[:s.index("\n**Segundo salto**")]; open(f,'w').write(s)
E
echo "== VERDE"; love . --test 2>&1 | grep -A3 "FALLA\|prueba(s)"
grep -rni "segundoSalto\|segundo salto\|saltarAntes" src tests main.lua GLOSSARY.md
if love . --test >/dev/null 2>&1; then git add src/motor.lua tests/motor_spec.lua entrega/SUPUESTOS.md GLOSSARY.md && git commit -q -F - <<'E'
R-80: quitar el doble salto

Reemplaza a R-20, que pedía lo contrario: R-80 es posterior y dice que en
la demo nadie lo usó. Solo se salta estando apoyado; tampoco queda el
salto en el aire al dejarse caer de una plataforma.

Co-Authored-By: Claude Opus 5.6 <noreply@anthropic.com>
E
fi
git diff 679e934~1 -- src/motor.lua | grep '^[-+].*salt'; git log --oneline -1; git status --short; git diff --stat; date -u
```


### Resultado

```
== ROJO
  FALLA en el aire no se puede saltar, ni soltando y volviendo a pulsar
         tras saltar: sigue cayendo igual
         al dejarse caer: sigue cayendo igual
  ok   la plataforma móvil va y vuelve sin salirse de su recorrido
--
38 prueba(s), 1 fallo(s)
== VERDE
38 prueba(s), 0 fallo(s)
ca462bd R-80: quitar el doble salto
 M entrega/REQUISITOS-RECIBIDOS.md
 entrega/REQUISITOS-RECIBIDOS.md | 12 ++++++++++++
 1 file changed, 12 insertions(+)
Tue Dec 22 05:10:52 UTC 2026
```


## 🤖 Agente · 05:10:58

**R-80 está terminado, en el commit `ca462bd`, con las 38 pruebas en verde.** Son menos que antes porque quité las del doble salto.

- **Salto:** solo se puede saltar estando apoyado, sea en el suelo o en una plataforma. Mantener la tecla sigue haciendo rebotar al personaje.
- **Caída sin saltar:** también quité ese salto en el aire. Tu respuesta 2 decía «sí» y también «no se tiene que quitar»; entendí que se quitaba porque era parte del mismo requisito. **Si querías conservarlo, dímelo.**
- **Prueba nueva:** comprueba que en el aire no se puede saltar, ni volviendo a pulsar ni al dejarse caer. Falló antes del cambio y ahora pasa.
- **Contradicción anotada:** [SUPUESTOS.md](/Users/rodrigo/dev/postulaciones/tm-dev-challenge/entrega/SUPUESTOS.md) explica que R-80 reemplaza a R-20 y por qué.

Pruébalo con F5: salta y vuelve a pulsar en el aire; no debería pasar nada.

## Lo que queda
Van unos 32 minutos. Con la prórroga tienes hasta el 40.

1. **Recortes:** anotar R-95 (silenciar con C) y R-71 (editor de niveles) en `SUPUESTOS.md`. Todavía no están escritos.
2. **Requisitos:** subir la versión final de `REQUISITOS-RECIBIDOS.md`.
3. **Fusión:** pasar `reto` a `main`. Ahora mismo `main` no tiene nada de este trabajo.
4. **Tú:** exportar la conversación con `/export` a `entrega/chat.md` y subirla.

Paro aquí. Con **«cierra la entrega»** hago del 1 al 3. Si prefieres intentar R-95, inicia su grill, pero antes habría que decidir qué tecla usar y qué sonido silenciar.


## 🧑 Usuario · 05:11:08

```
<command-message>grill-with-docs</command-message>
<command-name>/grill-with-docs</command-name>
<command-args>[REQUISITOS-RECIBIDOS.md](entrega/REQUISITOS-RECIBIDOS.md) Continuemos con el requisito 95, por favor.</command-args>
```


### Texto cargado por la herramienta · 05:11:08

```
Base directory for this skill: /Users/rodrigo/dev/postulaciones/tm-dev-challenge/.claude/skills/grill-with-docs

Call the Skill tool twice, for "grilling" and "domain-modeling".


ARGUMENTS: [REQUISITOS-RECIBIDOS.md](entrega/REQUISITOS-RECIBIDOS.md) Continuemos con el requisito 95, por favor.
```


### 🔧 Bash · 05:11:16

Check for existing sound and key usage

```
cd /Users/rodrigo/dev/postulaciones/tm-dev-challenge; grep -rnE "love\.(audio|sound)|sonido" --include=*.lua . ; echo ---; grep -rnE "tecla ==|C (copia|todos)|\"c\"" --include=*.lua .; grep -nE "\bC\b" README.md | head; date -u
```


### Resultado

```
---
main.lua:196:  if tecla == "tab" then panel = not panel end
main.lua:199:  if tecla == "e" then decision.terminarYa(requisitos) end
main.lua:200:  if tecla == "r" then fallo = nil; pcall(function () mundo:reiniciar() end) end
main.lua:212:  if tecla == "c" then
main.lua:219:  if tecla == "f5" then recargar() end
main.lua:220:  if tecla == "escape" then love.event.quit() end
tests/json_spec.lua:22:    local d = json.decodificar('{"a":"camión \\"con\\" comillas","b":"ñandú","c":"dos\nlíneas"}')
src/decision.lua:64:    if tecla == "1" or tecla == "kp1" then D.eleccion = "parar" end
src/decision.lua:65:    if tecla == "2" or tecla == "kp2" then D.eleccion = "seguir" end
src/decision.lua:73:  if D.estado == "cerrado" and tecla == "return" and R and R.acuse == "falló" then
src/decision.lua:79:    if tecla == "backspace" then
src/decision.lua:81:    elseif tecla == "return" and #D.motivo > 0 then
src/plan.lua:65:  if tecla == "up" then P.fila = math.max(1, P.fila - 1); P.escribiendo = enTexto(); return true end
src/plan.lua:66:  if tecla == "down" then P.fila = math.min(#P.filas + 1, P.fila + 1); P.escribiendo = enTexto(); return true end
src/plan.lua:70:    if tecla == "backspace" then
src/plan.lua:72:    elseif tecla == "return" and #P.noCabe > 0 then
src/plan.lua:79:  if tecla == "left" or tecla == "right" then
src/plan.lua:81:    local paso = (tecla == "right") and 1 or -1
src/plan.lua:85:  if tecla == "return" then P.fila = #P.filas + 1; P.escribiendo = true end
src/pintar.lua:54:    "flechas o A/D · espacio salta · R reinicia · C copia · E entrega ya · " ..
src/pintar.lua:103:    local ayuda = "1-9 copia uno · C todos · rueda baja · los tienes en entrega/"
233:## Cómo está montado
Tue Dec 22 05:11:16 UTC 2026
```


## 🤖 Agente · 05:11:24

## R-95 - Silenciar con C

**Lo que ya sé del código**, y por qué no se puede hacer tal cual:
- **No hay ningún sonido.** Ahora mismo, silenciar no tendría ningún efecto.
- **C ya está ocupada:** copia todos los requisitos, y lo dicen la ayuda de arriba y la del panel.
- **La tecla 0 está libre.** Encaja bien, porque del 1 al 9 ya copian un requisito cada una.

---

❓ **Q1** - **Conflicto de tecla**: ¿C pasa a silenciar, como pide el requisito, y «copiar todos» se muda a la tecla 0?

➡️ Sí. Se cumple R-95 al pie de la letra y no se pierde nada: «1-9 copia uno, 0 copia todos».

---

❓ **Q2** - **Qué se silencia**: ¿Añado un sonido corto al saltar, generado por código y sin archivos externos?

➡️ Sí, solo ese. Sin ningún sonido no podrías comprobar que C funciona. Lo anoto, porque R-95 no lo pide de forma explícita.

---

❓ **Q3** - **Alcance**: ¿C silencia todo el juego, incluidos los sonidos que se añadan después, y al abrirlo empieza siempre con sonido?

➡️ Sí. Se baja el volumen general, así que no hay que tocar cada sonido. Recordar la elección entre sesiones no lo pide nadie.

---

❓ **Q4** - **Aviso**: ¿La ayuda de arriba muestra el estado, «C silencia» o «C activa el sonido»?

➡️ Sí. Así se sabe por qué no suena.

---

## Si aceptas todo, haré esto
- **Código:**
  - `src/motor.lua` avisa de cuándo hubo un salto, sin llamar a LÖVE.
  - `src/sonido.lua`, nuevo, genera el sonido y silencia. Si el equipo no tiene audio, el juego sigue sin sonido.
  - `main.lua` y `src/pintar.lua` cambian las teclas y los textos.
- **Pruebas:** el motor avisa una sola vez por salto, y silenciar dos veces deja el sonido como estaba.
- **`SUPUESTOS.md`:** las cuatro decisiones.
- **Cierre:** suite en verde, commit `R-95: …` y paro. **Tendrás que cerrar y abrir el juego**, porque F5 no recarga `main.lua`. El oído lo pones tú: yo no puedo escucharlo.

No quedan más preguntas: con **«sí a todo»** lo implemento.

Van unos 33 minutos y el límite es el 40. Después de este recomiendo cerrar: R-71 queda como recorte, y faltan la fusión en `main` y tu `/export`.


## 🧑 Usuario · 05:13:51

Sobre la pregunta 1, que la letra C pase a silenciar y que la letra 0 pase a copiar todos, por favor.

Sobre la pregunta 2, añadamos un pequeño sonido al saltar y también cuando se golpea contra alguna superficie, por ejemplo, cuando se golpea con la parte baja o la parte del costado de una plataforma, que salga también un sonido diferente al saltar. Y cuando se usa un doble salto, que sea un sonido diferente al primer salto. Y también anótalo para tenerlo en cuenta.

Sobre la pregunta 3 sigue tu recomendación.

Sobre la pregunta 4, el aviso que sea el mismo aviso que sale cuando tú presionas la letra C o de la letra 1 a 9, que básicamente son los de copiar, pero que de repente se usen diferentes colores para silenciar un color cuando está silenciado, de repente un color amarillo, y cuando se vuelve a activar el color verde.


## 🧑 Usuario · 05:14:32

[Request interrupted by user]


## 🧑 Usuario · 05:15:27

Sobre la pregunta 1, que la letra C pase a silenciar y que la letra 0 pase a copiar todos, por favor.

Sobre la pregunta 2, añade un pequeño sonido al saltar y también cuando se golpea contra alguna superficie, por ejemplo cuando se golpea con la parte baja o la parte del costado de una plataforma, solo en esos escenarios. Cuando se golpea la parte izquierda o derecha de la pantalla no es necesario, y que sea un sonido diferente para cada uno de ellos. Vitamin, anótalo para tenerlo en cuenta.


Sobre la pregunta 3 sigue tu recomendación.

Sobre la pregunta 4, el aviso que sea el mismo aviso que sale cuando tú presionas la letra C o de la letra 1 a 9, que básicamente son los de copiar, pero que de repente se usen diferentes colores para silenciar un color cuando está silenciado, de repente un color amarillo, y cuando se vuelve a activar el color verde.


## 🤖 Agente · 05:15:43

Los golpes entran como dos sonidos distintos, cabeza y costado, además del salto. El aviso pasa a dibujarse aparte del panel, para que se vea también con el panel escondido.


### 🔧 Bash · 05:16:15

Implement R-95, run tests, and drive the real app in an isolated copy

```
cd /Users/rodrigo/dev/postulaciones/tm-dev-challenge; python3 - <<'E'
def sub(f,ps):
    s=open(f).read()
    for a,b in ps:
        assert s.count(a)==1,(f,a,s.count(a)); s=s.replace(a,b)
    open(f,'w').write(s)
open('src/sonido.lua','w').write('''--[[
  Lo que se oye. Los sonidos se generan aquí, sin archivos externos.

  El motor dice qué pasó en `mundo.eventos` y este módulo lo hace sonar. Si el
  equipo no tiene audio, el juego sigue igual pero callado.
]]
local sonido = {}

local MUESTREO = 22050

--- Un tono que va de `desde` a `hasta` Hz y se apaga. `onda` le da el timbre.
local function tono(desde, hasta, segundos, onda)
  local n = math.floor(MUESTREO * segundos)
  local datos = love.sound.newSoundData(n, MUESTREO, 16, 1)
  local fase = 0
  for i = 0, n - 1 do
    local avance = i / n
    fase = fase + (desde + (hasta - desde) * avance) / MUESTREO
    datos:setSample(i, onda(fase % 1) * (1 - avance) * 0.3)
  end
  return love.audio.newSource(datos, "static")
end

local function suave(f) return math.sin(f * 2 * math.pi) end
local function aspera(f) return f < 0.5 and 0.6 or -0.6 end

local fuentes = {}
pcall(function ()
  fuentes.salto = tono(320, 680, 0.13, suave)      -- sube
  fuentes.cabeza = tono(170, 70, 0.14, suave)      -- golpe grave
  fuentes.lado = tono(420, 260, 0.06, aspera)      -- toque seco
end)

--- Hace sonar lo que el motor diga que ha pasado en este paso.
function sonido.tocar(eventos)
  for nombre in pairs(eventos) do
    local f = fuentes[nombre]
    if f then f:stop(); f:play() end
  end
end

-- El estado es el volumen general: vale para cualquier sonido que se añada y
-- sobrevive a F5, que vuelve a cargar este módulo.
function sonido.silenciado()
  return love.audio.getVolume() == 0
end

--- Activa o desactiva el sonido. Devuelve si ha quedado silenciado.
function sonido.alternar()
  love.audio.setVolume(sonido.silenciado() and 1 or 0)
  return sonido.silenciado()
end

return sonido
''')
sub('src/motor.lua',[
('''  -- Primero las plataformas: el''','''  -- Lo que pasa en este paso: `salto`, `cabeza` o `lado`. Es para quien pinta o
  -- hace sonar; el motor no lo usa.
  self.eventos = {}
  local rozaba = self.rozando
  self.rozando = false

  -- Primero las plataformas: el'''),
("    j.vy = -IMPULSO\n    j.enSuelo = false\n","    j.vy = -IMPULSO\n    j.enSuelo = false\n    self.eventos.salto = true\n"),
('''      if j.vx > 0 then j.x = p.x - j.w elseif j.vx < 0 then j.x = p.x + p.w end
    end
  end
''','''      if j.vx > 0 then j.x = p.x - j.w elseif j.vx < 0 then j.x = p.x + p.w end
      self.rozando = true
    end
  end
  -- Solo al llegar: seguir empujando contra el costado no es otro golpe.
  if self.rozando and not rozaba then self.eventos.lado = true end
'''),
("        j.y = p.y + p.h\n        j.vy = 0\n","        j.y = p.y + p.h\n        j.vy = 0\n        self.eventos.cabeza = true\n"),
("        -- Lo alcanza de lado: lo empuja, y si detrás no hay hueco, espera.\n","        -- Lo alcanza de lado: lo empuja, y si detrás no hay hueco, espera.\n        self.rozando = true\n"),
("  m.inicio = {","  m.eventos = {}\n  m.inicio = {"),
])
sub('src/pintar.lua',[
("R reinicia · C copia ·","R reinicia · C silencia ·"),
("1-9 copia uno · C todos ·","1-9 copia uno · 0 todos ·"),
("function pintar.requisitos(R, copiado)","function pintar.requisitos(R)"),
])
s=open('src/pintar.lua').read()
i=s.index("  -- El aviso de copiado va en medio"); j=s.index("  if R.run then\n",i)
s=s[:i]+s[j:]
s=s.replace('''-- Cuánto está bajada la lista''','''local AVISOS = {
  verde = { fondo = { 0.1, 0.35, 0.2, 0.92 }, letra = { 0.6, 0.95, 0.7 } },
  amarillo = { fondo = { 0.42, 0.33, 0.05, 0.92 }, letra = { 1, 0.88, 0.4 } },
}

--- El aviso va en medio de la pantalla, no en una esquina del panel: si no se
-- ve, la tecla parece rota aunque haya funcionado.
function pintar.aviso(texto, color)
  local c = AVISOS[color]
  local W, H = love.graphics.getWidth(), love.graphics.getHeight()
  love.graphics.setColor(c.fondo)
  love.graphics.rectangle("fill", W / 2 - 190, H / 2 - 26, 380, 52, 8)
  love.graphics.setColor(c.letra)
  love.graphics.printf(texto, W / 2 - 180, H / 2 - 8, 360, "center")
  love.graphics.setColor(1, 1, 1)
end

-- Cuánto está bajada la lista''',1)
open('src/pintar.lua','w').write(s)
sub('main.lua',[
("-- `motor` y `pintar` no son","-- `motor`, `pintar` y `sonido` no son"),
('local pintar = require("src.pintar")\nlocal requisitos','local pintar = require("src.pintar")\nlocal sonido = require("src.sonido")\nlocal requisitos'),
('    pintar = require("src.pintar")\n    local nuevo','    pintar = require("src.pintar")\n    sonido = require("src.sonido")\n    local nuevo'),
('''local copiado = 0        -- segundos que queda el aviso en pantalla
local copiadoQue = ""    -- qué se copió, para decirlo en el aviso
''','''local aviso = { quedan = 0, texto = "", color = "verde" }   -- el del centro
'''),
("--- Sella el plan, abre","""local function avisar(texto, color)
  aviso.quedan, aviso.texto, aviso.color = 2.5, texto, color
end

--- Sella el plan, abre"""),
("  if copiado > 0 then copiado = copiado - dt end\n","  if aviso.quedan > 0 then aviso.quedan = aviso.quedan - dt end\n"),
('''isDown("space", "up", "w"),
    })
''','''isDown("space", "up", "w"),
    })
    sonido.tocar(mundo.eventos)
'''),
("  if panel then pintar.requisitos(requisitos, copiado > 0 and copiadoQue or nil) end\n","  if panel then pintar.requisitos(requisitos) end\n  if aviso.quedan > 0 then pintar.aviso(aviso.texto, aviso.color) end\n"),
("  -- C los copia todos, para","  -- 0 los copia todos, para"),
('      copiado, copiadoQue = 2.5, (requisitos.lista[n] or {}).id or ""\n','      avisar("copiado: " .. ((requisitos.lista[n] or {}).id or ""), "verde")\n'),
('  if tecla == "c" then\n    local texto','  if n == 0 then\n    local texto'),
('      copiado, copiadoQue = 2.5, "todos"\n    end\n  end\n','''      avisar("todos los requisitos, copiados", "verde")
    end
  end
  if tecla == "c" then
    if sonido.alternar() then avisar("sonido silenciado", "amarillo")
    else avisar("sonido activado", "verde") end
  end
'''),
])
s=open('tests/motor_spec.lua').read().rstrip()[:-3]+'''
  -- Cuántas veces sale `evento` en `pasos` pasos con la misma entrada.
  local function veces(m, evento, pasos, entrada)
    local n = 0
    for _ = 1, pasos do
      m:actualizar(1 / 60, entrada)
      if m.eventos[evento] then n = n + 1 end
    end
    return n
  end

  t("avisa de un salto una sola vez", function (esperar)
    local m = motor.nuevo()
    esperar(veces(m, "salto", 200, {}) == 0, "caer y aterrizar no es saltar")
    esperar(veces(m, "salto", 20, { saltar = true }) == 1, "uno por salto")
  end)

  t("avisa del golpe de cabeza contra una plataforma", function (esperar)
    local m = motor.nuevo()
    local j, p = m.jugador, m.plataformas[2]
    j.x, j.y, j.vy = p.x + 50, p.y + p.h + 10, -400
    esperar(veces(m, "cabeza", 20, {}) == 1, "una vez")
  end)

  t("avisa del golpe de lado una vez, aunque se siga empujando", function (esperar)
    local m = motor.nuevo()
    local j, p = m.jugador, m.plataformas[2]
    j.x, j.y, j.vy = p.x - j.w - 1, p.y - 20, 0
    esperar(veces(m, "lado", 10, { derecha = true }) == 1, "una vez")
  end)

  t("los bordes del nivel no cuentan como golpe", function (esperar)
    for _, hacia in ipairs({ "izquierda", "derecha" }) do
      esperar(veces(motor.nuevo(), "lado", 600, { [hacia] = true }) == 0, "borde: " .. hacia)
    end
  end)
end
'''
open('tests/motor_spec.lua','w').write(s)
open('tests/sonido_spec.lua','w').write('''-- Silenciar. Cómo suena cada cosa hay que oírlo.
return function (t)
  local sonido = require("src.sonido")

  t("silenciar y volver a activar deja el sonido como estaba", function (esperar)
    local antes = love.audio.getVolume()
    love.audio.setVolume(1)
    esperar(sonido.alternar() and love.audio.getVolume() == 0, "la primera silencia")
    esperar(not sonido.alternar() and love.audio.getVolume() == 1, "la segunda activa")
    love.audio.setVolume(antes)
  end)

  t("tocar aguanta eventos sin sonido", function (esperar)
    esperar(pcall(sonido.tocar, { loquesea = true }), "no debería reventar")
  end)
end
''')
sub('tests/correr.lua',[('"tests.pintar_spec", ','"tests.pintar_spec", "tests.sonido_spec", ')])
s=open('entrega/SUPUESTOS.md').read()
a="- **R-24, reiniciar con R** no devuelve la plataforma a su punto de partida.\n"
assert s.count(a)==1
s=s.replace(a,a+'''- **R-95, la tecla C ya copiaba todos los requisitos.** C pasa a silenciar, como
  pide R-95, y copiar todos se muda al 0.
- **R-95, no había ningún sonido que silenciar.** Añado tres, distintos entre sí:
  al saltar, al dar con la cabeza en una plataforma y al dar contra su costado.
  Los bordes de la pantalla no suenan.
- **R-95, alcance.** C silencia todo el juego, y al abrirlo empieza con sonido. El
  aviso es el mismo que al copiar: amarillo al silenciar, verde al activar.
''')
open('entrega/SUPUESTOS.md','w').write(s)
E
love . --test 2>&1 | grep -A4 "FALLA\|prueba(s)\|rror"; grep -n "copiado" main.lua src/pintar.lua
# main.lua real en copia aislada, sin partida: simula teclas
D=/private/tmp/claude-501/-Users-rodrigo-dev-postulaciones-tm-dev-challenge/054aa970-2e4c-49c1-940e-d46c7bbfb931/scratchpad/full; rm -rf $D; mkdir -p $D/entrega; cp -R main.lua conf.lua src tests $D/
cat >> $D/main.lua <<'E'
local U,DR,f=love.update,love.draw,0
requisitos.comoTexto=function() return "" end
function love.update(dt) U(dt); f=f+1
 if f==5 then love.keypressed("c"); print("vol tras C",love.audio.getVolume()) end
 if f==12 then love.keypressed("f5"); print("vol tras F5",love.audio.getVolume()) end
 if f==14 then love.keypressed("c"); print("vol tras C",love.audio.getVolume()) end
 if f==20 then love.keypressed("0"); love.keypressed("kp0"); print("fallo",fallo,falloRed); sonido.tocar({salto=true}); print("suenan",love.audio.getActiveSourceCount()); love.event.quit() end end
function love.draw() DR(); if f==8 or f==17 then local n=f; love.graphics.captureScreenshot(function(d) local h=io.open(love.filesystem.getSource().."/a"..n..".png","wb"); h:write(d:encode("png"):getString()); h:close() end) end end
E
(cd $D && love .); ls $D; date -u
```


### Resultado

```
  ok   un error se devuelve, no revienta
  ok   todos los .lua compilan

44 prueba(s), 0 fallo(s)
main.lua:216:      avisar("copiado: " .. ((requisitos.lista[n] or {}).id or ""), "verde")
main.lua:223:      avisar("todos los requisitos, copiados", "verde")
vol tras C	0
vol tras F5	0
vol tras C	1
fallo	nil	nil
suenan	1
a17.png
a8.png
conf.lua
entrega
main.lua
src
tests
Tue Dec 22 05:16:18 UTC 2026
```


### 🔧 Bash · 05:16:21

Commit R-95

```
cd /Users/rodrigo/dev/postulaciones/tm-dev-challenge; git add main.lua src/motor.lua src/pintar.lua src/sonido.lua tests entrega/SUPUESTOS.md && git commit -q -F - <<'E'
R-95: C silencia el juego, con sonidos al saltar y al golpearse

C ya copiaba todos los requisitos; eso pasa a la tecla 0. Como no había
nada que silenciar, añade tres sonidos generados por código: salto, golpe
de cabeza y golpe de lado contra una plataforma. El aviso sale también
con el panel escondido: amarillo al silenciar, verde al activar.

Co-Authored-By: Claude Opus 5.6 <noreply@anthropic.com>
E
git log --oneline -1; git status --short; date -u
```


### Resultado

```
b3e4973 R-95: C silencia el juego, con sonidos al saltar y al golpearse
 M entrega/REQUISITOS-RECIBIDOS.md
Tue Dec 22 05:16:21 UTC 2026
```


### 🔧 Read · 05:16:22

```
{
  "file_path": "/private/tmp/claude-501/-Users-rodrigo-dev-postulaciones-tm-dev-challenge/054aa970-2e4c-49c1-940e-d46c7bbfb931/scratchpad/full/a8.png"
}
```


### Resultado

```
[imagen]
```


### 🔧 Read · 05:16:22

```
{
  "file_path": "/private/tmp/claude-501/-Users-rodrigo-dev-postulaciones-tm-dev-challenge/054aa970-2e4c-49c1-940e-d46c7bbfb931/scratchpad/full/a17.png"
}
```


### Resultado

```
[imagen]
```


## 🤖 Agente · 05:16:27

⏰ **Van unos 37 minutos de 40: toca cerrar.** R-95 está terminado, en el commit `b3e4973`, con las 44 pruebas en verde.

**Cierra y abre el juego con `love .`** (F5 no basta) y escucha los sonidos: comprobé que se reproducen, pero no puedo oírlos.

- **C:** silencia y activa todo el sonido. El aviso sale en amarillo al silenciar y en verde al activar, también con el panel escondido.
- **0:** copia todos los requisitos. Del 1 al 9 siguen igual.
- **Tres sonidos distintos:** salto, golpe de cabeza y golpe de costado contra una plataforma. Los bordes de la pantalla no suenan, y seguir empujando contra un costado no repite el sonido.
- **Supuestos:** todo está anotado en [SUPUESTOS.md](/Users/rodrigo/dev/postulaciones/tm-dev-challenge/entrega/SUPUESTOS.md).

## Para entregar
**Yo, si respondes «cierra la entrega»:**
1. Anotar R-71 (editor de niveles) como recorte. Todavía no está escrito.
2. Anotar que los sonidos no los comprobó nadie de oído, salvo que me digas que ya los escuchaste.
3. Subir la versión final de `REQUISITOS-RECIBIDOS.md`.
4. Fusionar `reto` en `main`, que aún no tiene nada de este trabajo.

**Tú, después:**
1. Usa `/export` y guarda la conversación completa en `entrega/chat.md`. **Sin ella no evalúan la entrega.**
2. Haz commit de ese archivo y sube `main` a tu repositorio público.


## 🧑 Usuario · 05:17:06

```
<command-message>grill-with-docs</command-message>
<command-name>/grill-with-docs</command-name>
<command-args>[REQUISITOS-RECIBIDOS.md](entrega/REQUISITOS-RECIBIDOS.md) Continuemos con el requisito 71, por favor.</command-args>
```


### Texto cargado por la herramienta · 05:17:06

```
Base directory for this skill: /Users/rodrigo/dev/postulaciones/tm-dev-challenge/.claude/skills/grill-with-docs

Call the Skill tool twice, for "grilling" and "domain-modeling".


ARGUMENTS: [REQUISITOS-RECIBIDOS.md](entrega/REQUISITOS-RECIBIDOS.md) Continuemos con el requisito 71, por favor.
```


## 🤖 Agente · 05:17:13

## R-71 - Editor de niveles

⏰ Van casi 38 minutos de 40. Por eso hay una sola decisión:

❓ **Q1** - **¿Lo dejamos fuera y lo anotamos como recorte?**

➡️ **Sí.** Podría escribir una versión mínima, pero no te daría tiempo a probarla ni a cerrar la entrega. Hay motivos concretos:
- **Es otra pantalla completa:** dibujar, borrar, guardar y cargar, además de pasar del editor al juego.
- **Faltan definiciones:** qué se puede dibujar, si incluye plataformas móviles, dónde se guarda y qué pasa si el nivel no se puede jugar.
- **Pone en riesgo lo que ya funciona:** toca el arranque, el teclado y cómo se crea el nivel. El reto dice que dejar algo fuera por escrito puntúa más que entregarlo a medias.

**Texto que pondría en `SUPUESTOS.md`:**

> **R-71, editor de niveles.** Llegó en el minuto 28 y no cabe bien hecho: necesita otra pantalla, guardado y carga, y toca el arranque del juego. Prefiero entregar lo demás funcionando y probado. Primer paso si se retoma: cargar el nivel desde un archivo, y dibujarlo después.

Ese primer paso sigue tu plan sellado: dividir en tareas pequeñas y empezar por algo que se pueda probar.

## Si dices «sí», cierro la entrega de una vez
1. Anoto el recorte de R-71 y quito los ejemplos de plantilla de `SUPUESTOS.md`.
2. Anoto que los sonidos no se comprobaron de oído. **Si ya los escuchaste, dímelo** y no lo pongo.
3. Subo `REQUISITOS-RECIBIDOS.md` en su versión final.
4. Fusiono `reto` en `main` y compruebo que las pruebas pasan ahí.

**Después te toca a ti:** `/export` a `entrega/chat.md`, commit y subir `main`.


## 🧑 Usuario · 05:17:26

Explorémoslo para ver qué tan complejo es.


### 🔧 Bash · 05:17:30

Inspect what a level editor would touch

```
cd /Users/rodrigo/dev/postulaciones/tm-dev-challenge; grep -n "^function" src/json.lua src/decision.lua src/plan.lua; grep -rn "mouse\|io.open\|love.filesystem" --include=*.lua main.lua src; grep -n "plataformas\[" tests/*.lua | wc -l; wc -l src/motor.lua main.lua src/plan.lua; date -u
```


### Resultado

```
src/json.lua:102:function json.decodificar(txt)
src/decision.lua:34:function D.terminarYa(R)
src/decision.lua:43:function D.actualizar(R)
src/decision.lua:60:function D.teclado(tecla, R)
src/decision.lua:90:function D.texto(t)
src/decision.lua:95:function D.enviar(R)
src/decision.lua:109:function D.dibujar(R)
src/decision.lua:190:function D.bloquea()
src/decision.lua:197:function D.cerrarAviso(R)
src/plan.lua:45:function P.abrir()
src/plan.lua:49:function P.hoja()
src/plan.lua:62:function P.teclado(tecla)
src/plan.lua:89:function P.texto(t)
src/plan.lua:93:function P.dibujar()
main.lua:86:  local f = io.open("entrega/PLAN-SELLADO.md", "w")
src/decision.lua:26:  local f = io.open("entrega/REQUISITOS-RECIBIDOS.md", "a")
src/requisitos.lua:58:  local f = io.open("entrega/REQUISITOS-RECIBIDOS.md", "a")
src/requisitos.lua:78:  local f = io.open("entrega/REQUISITOS-RECIBIDOS.md", "r")
src/requisitos.lua:91:  local f = io.open(MARCA, "w")
src/requisitos.lua:112:  local f = io.open(MARCA, "r")
src/hilo_red.lua:90:  local f = io.open(salida, "r")
      15
     154 src/motor.lua
     236 main.lua
     132 src/plan.lua
     522 total
Tue Dec 22 05:17:30 UTC 2026
```


## 🤖 Agente · 05:17:38

**Complejidad media: escribirlo es asumible, pero cerrarlo bien no cabe antes del minuto 40** (van unos 38 y medio).

## Qué habría que tocar

| Pieza | Dificultad | Qué encontré en el código |
|---|---|---|
| **Dibujar con el ratón** | Baja | Solo se usa la rueda. `pintar.encaje` ya da la escala; basta con invertirla para saber dónde haces clic. |
| **Nivel desde datos** | Media | Las plataformas están fijas en `motor.nuevo`, y las pruebas las piden por su posición en la lista en 15 líneas. Habría que mantener el nivel actual como predeterminado. |
| **Guardar y cargar** | Media | `json.lua` solo lee, no escribe. Habría que añadir la escritura y aguantar un archivo roto sin dejar el juego sin arrancar. |
| **Pantalla del editor** | Media | Hay que pausar el juego y separar las teclas del panel, del plan y de la decisión del minuto 30. |
| **Niveles válidos** | Alta | Hoy nada impide encerrar al personaje, borrar el suelo o tapar el inicio. Es donde más fallos esperaría. |

## La versión mínima
Una tecla abre el editor, arrastras para crear una plataforma fija, clic derecho para borrarla y otra tecla guarda. El suelo no se puede borrar y no se editan plataformas móviles.

**Para mí** serían unos pocos minutos: R-95, que era más pequeño, me llevó unos cuatro. **Para ti** habría que sumar definir las reglas y probarla con el ratón, algo que las pruebas automáticas no cubren bien.

## Mi recomendación
**Dejarlo fuera y cerrar ahora.** `main` sigue sin nada de tu trabajo, y eso pesa más que un editor sin probar. Esta exploración, además, sirve como motivo del recorte: la resumo en `SUPUESTOS.md` junto con la versión mínima como siguiente paso.

- **«Cierra»**: anoto el recorte, subo los requisitos y fusiono en `main`. Luego te toca `/export` a `entrega/chat.md`.
- **«Hazlo igualmente»**: primero fusiono lo que ya funciona en `main`, y hago el editor en una rama aparte. Quedaría fuera de tiempo, y habría que decirlo en la entrega.


## 🧑 Usuario · 05:19:29

Lo acabo de probar y sí funciona bien, los sonidos se escuchan decentes. Sobre el requisito 71 dejémoslo de lado porque no va a alcanzar el tiempo. Coméntame cuáles serían los siguientes pasos para ya finalizar la entrega.


### 🔧 Bash · 05:19:41

Record the R-71 cut, commit, test a clean clone, and check remotes

```
cd /Users/rodrigo/dev/postulaciones/tm-dev-challenge; V=$(love --version); echo "$V"; python3 - <<'E'
f='entrega/SUPUESTOS.md'; s=open(f).read()
i=s.index("- (ejemplo) *R-30"); j=s.index("- **R-01, «no se sale"); s=s[:i]+s[j:]
i=s.index("- (ejemplo) *R-70"); j=s.index("## Lo que me dio la IA")
s=s[:i]+'''- **R-71, editor de niveles.** Llegó en el minuto 28. Necesita otra pantalla,
  dibujar con el ratón, guardar y volver a cargar el nivel, y no cabe bien hecho en
  el tiempo que quedaba. Se prefirió entregar lo demás terminado y probado.
- **R-20, doble salto.** Se hizo y se quitó, porque R-80 pide quitarlo.

'''+s[j:]
s=s.rstrip()+'''

- El código y las pruebas los escribió el agente. Los sonidos y el juego se
  probaron a mano en macOS; **no se ha probado en Windows ni en Linux**.
- **Sin comprobar:** qué pasa en un equipo sin salida de audio. El código está
  escrito para seguir callado, pero nadie lo ha visto en uno.
'''
open(f,'w').write(s)
E
git add entrega/SUPUESTOS.md entrega/REQUISITOS-RECIBIDOS.md && git commit -q -m "R-71: queda fuera, con el motivo, y requisitos finales

Co-Authored-By: Claude Opus 5.6 <noreply@anthropic.com>"
cat entrega/SUPUESTOS.md; git log --oneline main..reto; git status --short; git remote -v; git branch -vv
D=/private/tmp/claude-501/-Users-rodrigo-dev-postulaciones-tm-dev-challenge/054aa970-2e4c-49c1-940e-d46c7bbfb931/scratchpad/limpio; rm -rf $D; git clone -q -b reto . $D && (cd $D && love . --test 2>&1 | tail -1); date -u
grep -n -i "entrega\|plazo\|envía\|enviar" POSTULAR.md .claude/skills/tm-reto/SKILL.md | head -20
```


### Resultado

```
LOVE 11.5 (Mysterious Mysteries)
# Supuestos y recortes

Este archivo es parte de la entrega, no un anexo. Escríbelo mientras trabajas,
no al final: al final no te va a dar tiempo.

## Lo que asumí

Una línea por decisión que tuviste que tomar porque el requisito no la definía.
Formato libre; el contenido importa más que la forma.

- **R-01, «no se sale de la pantalla».** Asumo que «pantalla» es el nivel
  completo, no la ventana. El nivel mide siempre 960×540 y se escala entero a la
  ventana, con bandas si cambia la proporción.
- **R-01, el panel tapa parte del nivel**, o todo si la ventana es muy pequeña.
  Se deja así: es una herramienta del reto, no parte del juego, y TAB lo esconde.
- **R-01, mantener pulsado el salto hace que el personaje rebote.** El requisito
  no lo define y se deja como venía en el armazón.
- **R-14 pide pruebas, y además corregí `util.lua`.** Tres funciones no hacían lo
  que dicen: `reloj(65)` daba `1:5`, `contar` se saltaba el último elemento y
  `porcentaje` truncaba en vez de redondear.
- **R-14, `reloj`:** un tiempo negativo se enseña como `0:00`, y pasada la hora
  siguen creciendo los minutos (`62:05`).
- **R-14, `porcentaje`:** más del 100 % no se limita, para no esconder un error de
  quien llama. Con total 0 devuelve 0.
- **R-14, `limitar` con el mínimo mayor que el máximo** queda sin definir y sin
  prueba: es un mal uso de la función, no un caso que haya que sostener.
- **R-20 y R-80 se contradicen:** uno pide el doble salto y el otro quitarlo. Manda
  R-80, que es posterior y da un motivo. R-20 se hizo (commit `679e934`) y R-80 lo
  borra entero, incluido el salto en el aire al dejarse caer de una plataforma.
- **R-18, «de un vistazo».** No es medible tal cual. Asumo un contraste mínimo de
  3:1 (el de WCAG para gráficos) entre personaje, plataformas y fondo, con prueba,
  más una revisión visual. Antes, plataformas y fondo estaban en 1.5.
- **R-24, qué plataforma se mueve.** No había ninguna, así que añado una tercera,
  a la altura de la primera, que va y vuelve entre x=420 y x=800.
- **R-24, arrastre.** Solo te lleva si estás apoyado encima. Al saltar no
  conservas su velocidad.
- **R-24, obstáculos.** Si te lleva contra otra plataforma o el borde, te quedas
  parado y ella sigue por debajo. Si te alcanza de lado te empuja, y si no hay
  hueco detrás espera: nunca aplasta.
- **R-24, reiniciar con R** no devuelve la plataforma a su punto de partida.
- **R-95, la tecla C ya copiaba todos los requisitos.** C pasa a silenciar, como
  pide R-95, y copiar todos se muda al 0.
- **R-95, no había ningún sonido que silenciar.** Añado tres, distintos entre sí:
  al saltar, al dar con la cabeza en una plataforma y al dar contra su costado.
  Los bordes de la pantalla no suenan.
- **R-95, alcance.** C silencia todo el juego, y al abrirlo empieza con sonido. El
  aviso es el mismo que al copiar: amarillo al silenciar, verde al activar.

## Lo que dejé fuera, y por qué

Lo mismo, para lo que no hiciste. Dejar algo fuera con el motivo escrito puntúa
más que entregarlo a medias.

- **R-71, editor de niveles.** Llegó en el minuto 28. Necesita otra pantalla,
  dibujar con el ratón, guardar y volver a cargar el nivel, y no cabe bien hecho en
  el tiempo que quedaba. Se prefirió entregar lo demás terminado y probado.
- **R-20, doble salto.** Se hizo y se quitó, porque R-80 pide quitarlo.

## Lo que me dio la IA y no verifiqué

Si algo salió del modelo y no lo comprobaste, dilo aquí. **No resta.** Lo que no
sobrevive es entregarlo como propio sin haberlo mirado.

- El código y las pruebas los escribió el agente. Los sonidos y el juego se
  probaron a mano en macOS; **no se ha probado en Windows ni en Linux**.
- **Sin comprobar:** qué pasa en un equipo sin salida de audio. El código está
  escrito para seguir callado, pero nadie lo ha visto en uno.
bf8b5af R-71: queda fuera, con el motivo, y requisitos finales
b3e4973 R-95: C silencia el juego, con sonidos al saltar y al golpearse
ca462bd R-80: quitar el doble salto
b25240c R-24: plataforma móvil que lleva al personaje
a58cb3e R-18: personaje y plataformas se distinguen de un vistazo
eded57e entrega: plan sellado y requisitos recibidos hasta ahora
679e934 R-20: segundo salto en el aire
e1d00be R-14: pruebas de todas las utilidades y tres correcciones
b72353f R-01: nivel fijo escalado a la ventana y pruebas de colisión
origin	git@github.com:rodrigop23/tm-dev-challenge.git (fetch)
origin	git@github.com:rodrigop23/tm-dev-challenge.git (push)
upstream	https://github.com/Tailor-Mind/tm-dev-challenge (fetch)
upstream	https://github.com/Tailor-Mind/tm-dev-challenge (push)
  main 4381381 [origin/main: ahead 1] chore: instalar los skills de Matt Pocock con tracker en archivos locales
* reto bf8b5af R-71: queda fuera, con el motivo, y requisitos finales
44 prueba(s), 0 fallo(s)
Tue Dec 22 05:19:43 UTC 2026
POSTULAR.md:91:plazo. Así que no depende de que copies bien esta respuesta: si cierras la
POSTULAR.md:120:## Lo que entregas
POSTULAR.md:123:carpeta `entrega/`, que no está ignorada:
POSTULAR.md:126:- **`entrega/chat.md`** — la conversación entera con tu agente, sin editar. Sin esto no
POSTULAR.md:129:- `entrega/SUPUESTOS.md` — lo que asumiste y lo que dejaste fuera;
POSTULAR.md:130:- `entrega/PLAN-SELLADO.md` y `entrega/REQUISITOS-RECIBIDOS.md`, tal como estén;
.claude/skills/tm-reto/SKILL.md:41:**La decisión del minuto 30** — cuando el juego pregunte si entregas o quieres
.claude/skills/tm-reto/SKILL.md:75:`entrega/SUPUESTOS.md` con el motivo: eso puntúa más que entregarlo a medias.
```


### 🔧 Bash · 05:19:45

Read submission instructions and check the repo's visibility

```
cd /Users/rodrigo/dev/postulaciones/tm-dev-challenge; sed -n 80,145p POSTULAR.md; grep -n -i "repo\|billy" .claude/skills/tm-*/SKILL.md | head; gh repo view rodrigop23/tm-dev-challenge --json visibility,defaultBranchRef 2>&1 | head -5
```


### Resultado

````
  --data-urlencode "lang=es" \
  --data-urlencode "respuesta=<la especificación, tal como la escribiste>"
```

Responde con tu **clave**:

```json
{ "ok": true, "clave": "K7QM2F", "mensaje": "..." }
```

**Esa misma clave te llega al correo**, con las instrucciones completas y el
plazo. Así que no depende de que copies bien esta respuesta: si cierras la
terminal, está en tu bandeja. Si no aparece en unos minutos, mira en spam.

Con ella se abre el reto:

```bash
love . --run tu@correo.com --clave K7QM2F
```

Si aun así no la encuentras, escribe a `billy@tailormind.io` y te la
reenviamos — no se pierde nada por eso.

## Durante el reto, sin skill

El panel del juego ya te lo da todo —requisitos, reloj, copiar con `C` o `1-9`—,
pero si prefieres que tu agente hable con el servidor directamente:

```bash
# qué va llegando y cuánto tiempo queda
curl -sSL -G "$ENDPOINT" --data-urlencode "accion=estado" --data-urlencode "run=<id>"

# la decisión del minuto 30, si el juego se cerró y quieres mandarla a mano
curl -sSL -G "$ENDPOINT" --data-urlencode "accion=decidir" \
  --data-urlencode "run=<id>" --data-urlencode "eleccion=parar" \
  --data-urlencode "motivo=<una línea>"
```

El `<id>` de tu partida está en el fichero `.tm-run`, primera línea.

## Lo que entregas

Igual para todo el mundo, uses lo que uses. Lo que no es código va en la
carpeta `entrega/`, que no está ignorada:

- el juego;
- **`entrega/chat.md`** — la conversación entera con tu agente, sin editar. Sin esto no
  evaluamos, y da igual de qué herramienta salga: exporta, copia y pega, o lo que
  haga falta;
- `entrega/SUPUESTOS.md` — lo que asumiste y lo que dejaste fuera;
- `entrega/PLAN-SELLADO.md` y `entrega/REQUISITOS-RECIBIDOS.md`, tal como estén;
- un commit por requisito, con `R-xx:` delante del mensaje.
.claude/skills/tm-apply/SKILL.md:30:| `repo` | no | Si ya hiciste el take-home, su URL |
.claude/skills/tm-apply/SKILL.md:53:1. **Un enlace de Drive compartido solo con `billy@tailormind.io`.** Es lo más
.claude/skills/tm-apply/SKILL.md:132:aparece en unos minutos, que mire spam antes de escribir a `billy@tailormind.io`.
.claude/skills/tm-apply/SKILL.md:157:- No rellenes el campo `repo` salvo que exista de verdad y la persona lo diga.
.claude/skills/tm-reto/SKILL.md:16:El identificador de la partida, que está en `.tm-run` dentro del repo del reto:
.claude/skills/tm-reto/SKILL.md:52:miramos es si encaja con lo que hay en el repositorio.
{"defaultBranchRef":{"name":"main"},"visibility":"PUBLIC"}
````


## 🤖 Agente · 05:19:54

**El juego está listo; a la entrega le falta la conversación y subirlo todo a GitHub.** Los 40 minutos ya se cumplieron, así que no toques más el código.

Dejé hecho el último commit, `bf8b5af`: R-71 anotado como recorte con su motivo, y la versión final de los requisitos. Lo hice justo al borde del minuto 40. En un clon limpio, las 44 pruebas pasan.

## Tus pasos

**1. Revisa la última sección de [SUPUESTOS.md](/Users/rodrigo/dev/postulaciones/tm-dev-challenge/entrega/SUPUESTOS.md).** En «Lo que me dio la IA y no verifiqué» escribí que el código y las pruebas son del agente, y que tú probaste el juego y los sonidos a mano en macOS. **Corrígelo si no es exacto**, por ejemplo si no leíste los cambios o si algo no lo probaste.

**2. Exporta la conversación** con `/export` y guárdala completa, sin editar, en `entrega/chat.md`. Sin ella no evalúan. Antes de subirla, busca si aparece tu clave o algún dato privado: el repositorio es público, y esta conversación incluye tu correo.

**3. Haz commit, fusiona y sube:**
```bash
git add entrega/
git commit -m "entrega: conversación completa con el agente"
git switch main
git merge reto
git push origin main
```

**4. Compruébalo como lo verá quien corrige:**
```bash
git clone https://github.com/rodrigop23/tm-dev-challenge.git /tmp/revision
cd /tmp/revision && love . --test && love .
```
En GitHub, `entrega/` debe tener cuatro archivos: `chat.md`, `PLAN-SELLADO.md`, `REQUISITOS-RECIBIDOS.md` y `SUPUESTOS.md`.

**5. Envía el enlace** como indique el correo que trajo tu clave. Ahí están también el plazo y las instrucciones; en el repositorio no se explica cómo mandarlo.

## Lo que entregas

| Requisito | Estado |
|---|---|
| R-01, R-14, R-18, R-24, R-95 | Hechos |
| R-20, doble salto | Hecho, y luego quitado por R-80 |
| R-80, quitar el doble salto | Hecho |
| R-71, editor de niveles | Fuera, con motivo |

Si quieres, cuando tengas `chat.md` en su sitio dime **«sube la entrega»** y hago yo los pasos 3 y 4.


## 🧑 Usuario · 05:21:18

Ya revisé la sección de supuestos y está todo bien. Sobre el exportar las conversaciones, ¿puedes realizarlo por favor? Porque no tengo el skill directamente para exportar o el comando de exportar en esta sesión. Una vez exportado, por favor haces el commit, lo fusionas y lo subes. Yo me encargo de hacer la prueba del punto 4 y te aviso para que realices el envío.


### 🔧 Bash · 05:21:25

Locate this session's transcript and scan it for private data

```
P=~/.claude/projects/-Users-rodrigo-dev-postulaciones-tm-dev-challenge; ls -la $P; cd $P; python3 - <<'E'
import json,glob,collections
for f in glob.glob('*.jsonl'):
    c=collections.Counter(); first=None
    for l in open(f):
        d=json.loads(l); t=d.get('type'); m=d.get('message') or {}
        ct=m.get('content') if isinstance(m,dict) else None
        if isinstance(ct,str): c[t+':str'+(':meta' if d.get('isMeta') else '')]+=1; first=first or (t=='user' and ct[:150])
        elif ct:
            for b in ct: c[t+':'+b['type']+(':meta' if d.get('isMeta') else '')+(':side' if d.get('isSidechain') else '')]+=1
        else: c[t+':'+str(d.get('subtype',''))]+=1
    print(f,dict(c),first)
E
grep -oE "[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[a-z]{2,}" 054aa970*.jsonl | sort | uniq -c
grep -oiE "clave[^a-z]{1,4}[A-Z0-9]{5,8}\b" 054aa970*.jsonl | sort | uniq -c
wc -l /Users/rodrigo/dev/postulaciones/tm-dev-challenge/.tm-run
```


### Resultado

```
total 7528
drwx------@ 10 rodrigo  staff      320 Dec 21 23:44 .
drwx------@ 83 rodrigo  staff     2656 Dec 21 23:31 ..
drwx------@  3 rodrigo  staff       96 Dec 21 23:44 054aa970-2e4c-49c1-940e-d46c7bbfb931
-rw-------@  1 rodrigo  staff  1582539 Dec 22 00:21 054aa970-2e4c-49c1-940e-d46c7bbfb931.jsonl
drwx------@  3 rodrigo  staff       96 Dec 21 23:31 70341485-6ee8-4073-84e5-ae61f2fc5505
-rw-------@  1 rodrigo  staff   529958 Dec 21 23:40 70341485-6ee8-4073-84e5-ae61f2fc5505.jsonl
drwx------@  4 rodrigo  staff      128 Dec 21 23:41 7a45ce89-377d-4b0f-ad62-98f8d0e5ded3
-rw-------@  1 rodrigo  staff   692383 Dec 21 23:45 7a45ce89-377d-4b0f-ad62-98f8d0e5ded3.jsonl
drwx------@  3 rodrigo  staff       96 Dec 21 23:40 adf65866-18c6-4c86-8e11-98313caf432e
-rw-------@  1 rodrigo  staff   436806 Dec 21 23:42 adf65866-18c6-4c86-8e11-98313caf432e.jsonl
70341485-6ee8-4073-84e5-ae61f2fc5505.jsonl {'custom-title:': 8, 'session-owner:': 7, 'api-request-route:': 8, 'queue-operation:': 16, 'user:str': 8, 'user:text:meta': 1, 'attachment:': 14, 'data-flow-records:': 24, 'atis-latch:': 7, 'api-request-shape:': 1, 'api-request-blob:text': 5, 'api-request-blob:tool_addition': 3, 'api-request:': 16, 'last-prompt:': 7, 'agent-name:': 6, 'assistant:thinking': 7, 'assistant:text': 9, 'system:stop_hook_summary': 8, 'call-started:': 7, 'tools-used:': 1, 'assistant:tool_use': 8, 'user:tool_result': 8, 'cost-state:': 1} <command-message>tm-apply</command-message>
<command-name>/tm-apply</command-name>
7a45ce89-377d-4b0f-ad62-98f8d0e5ded3.jsonl {'custom-title:': 7, 'session-owner:': 6, 'api-request-route:': 10, 'agent-name:': 6, 'queue-operation:': 6, 'user:str': 3, 'attachment:': 15, 'data-flow-records:': 11, 'atis-latch:': 6, 'api-request-shape:': 1, 'api-request-blob:text': 8, 'api-request-blob:tool_addition': 3, 'api-request:': 7, 'last-prompt:': 7, 'call-started:': 4, 'tools-used:': 2, 'assistant:thinking': 4, 'assistant:text': 5, 'assistant:tool_use': 7, 'user:tool_result': 7, 'api-request-blob:thinking': 2, 'api-request-blob:tool_use': 5, 'api-request-blob:tool_result': 5, 'system:stop_hook_summary': 3, 'cost-state:': 2, 'mode:': 1} Instala los skills de Matt Pocock y configúralos para local, por favor, solo para que estén con archivos locales.
054aa970-2e4c-49c1-940e-d46c7bbfb931.jsonl {'custom-title:': 25, 'session-owner:': 24, 'api-request-route:': 44, 'queue-operation:': 48, 'user:str': 24, 'user:text:meta': 12, 'attachment:': 27, 'data-flow-records:': 69, 'atis-latch:': 24, 'api-request-shape:': 1, 'api-request-blob:text': 26, 'api-request-blob:tool_addition': 3, 'api-request:': 47, 'last-prompt:': 28, 'call-started:': 24, 'tools-used:': 8, 'assistant:tool_use': 34, 'user:tool_result': 34, 'api-request-blob:tool_use': 14, 'api-request-blob:tool_result': 14, 'agent-name:': 22, 'assistant:thinking': 35, 'assistant:text': 28, 'system:stop_hook_summary': 22, 'cost-state:': 7, 'mode:': 20, 'api-request-blob:thinking': 3, 'user:text': 1} <command-message>grill-with-docs</command-message>
<command-name>/grill-with-docs</command-name>
<command-args>[REQUISITOS-RECIBIDOS.md](entrega/REQUI
adf65866-18c6-4c86-8e11-98313caf432e.jsonl {'custom-title:': 6, 'session-owner:': 5, 'api-request-route:': 6, 'queue-operation:': 2, 'user:str': 1, 'user:text:meta': 1, 'attachment:': 14, 'data-flow-records:': 5, 'atis-latch:': 5, 'api-request-shape:': 1, 'api-request-blob:text': 5, 'api-request-blob:tool_addition': 3, 'api-request:': 4, 'last-prompt:': 5, 'agent-name:': 4, 'call-started:': 2, 'tools-used:': 1, 'assistant:tool_use': 3, 'user:tool_result': 3, 'assistant:thinking': 2, 'assistant:text': 2, 'system:stop_hook_summary': 1, 'cost-state:': 1} <command-message>tm-reto</command-message>
<command-name>/tm-reto</command-name>
   9 billy@tailormind.io
  33 noreply@anthropic.com
   3 [correo personal oculto]
   2 rodrigop_23@outlook.es
   4 tgit@github.com
   2 tu@correo.com
   2 clave K7QM2F
   3 clave llega
       1 /Users/rodrigo/dev/postulaciones/tm-dev-challenge/.tm-run
Shell cwd was reset to /Users/rodrigo/dev/postulaciones/tm-dev-challenge
```


### 🔧 Bash · 05:21:40

Export the challenge sessions to Markdown and scan for private data

```
cd /Users/rodrigo/dev/postulaciones/tm-dev-challenge; S=/private/tmp/claude-501/-Users-rodrigo-dev-postulaciones-tm-dev-challenge/054aa970-2e4c-49c1-940e-d46c7bbfb931/scratchpad/exportar.py
cat > $S <<'E'
import json,os,re
P=os.path.expanduser('~/.claude/projects/-Users-rodrigo-dev-postulaciones-tm-dev-challenge/')
SES=[('adf65866-18c6-4c86-8e11-98313caf432e','Consulta del estado del reto'),
     ('7a45ce89-377d-4b0f-ad62-98f8d0e5ded3','Instalación de los skills'),
     ('054aa970-2e4c-49c1-940e-d46c7bbfb931','Implementación de los requisitos')]
def cerca(t,l=''):
    n=max([3]+[len(x)+1 for x in re.findall(r'`{3,}',t)]); f='`'*n
    return f'{f}{l}\n{t.rstrip()}\n{f}\n'
out=['# Conversación con el agente\n',
'Exportada a Markdown desde los registros de sesión de Claude Code, que guardan cada mensaje. '
'Están los mensajes de las dos partes, las llamadas a herramientas y sus resultados, sin resumir. '
'No están el razonamiento interno del modelo ni los mensajes de configuración que añade la herramienta. '
'Las imágenes que abrió el agente se indican, pero no se incluyen. Horas en UTC.\n']
for i,(s,tit) in enumerate(SES,1):
    out.append(f'\n---\n\n# Sesión {i}: {tit}\n'); vistos=set(); n=0
    for l in open(P+s+'.jsonl'):
        d=json.loads(l)
        if d.get('type') not in('user','assistant') or d.get('uuid') in vistos: continue
        vistos.add(d.get('uuid')); c=d['message']['content']; h=(d.get('timestamp')or'')[11:19]; n+=1
        if isinstance(c,str): c=[{'type':'text','text':c}]
        for b in c:
            t=b['type']
            if t=='text' and b['text'].strip():
                if d['type']=='assistant': out.append(f'\n## 🤖 Agente · {h}\n\n{b["text"]}\n')
                elif d.get('isMeta'): out.append(f'\n### Texto cargado por la herramienta · {h}\n\n'+cerca(b['text']))
                else: out.append(f'\n## 🧑 Usuario · {h}\n\n'+(cerca(b['text']) if '<command-' in b['text'] else b['text']+'\n'))
            elif t=='tool_use': 
                inp=b['input']; x=inp.get('command') if b['name']=='Bash' else json.dumps(inp,ensure_ascii=False,indent=2)
                out.append(f'\n### 🔧 {b["name"]} · {h}\n\n'+(inp.get('description','')+'\n\n' if b['name']=='Bash' else '')+cerca(x))
            elif t=='tool_result':
                r=b.get('content') or ''
                if not isinstance(r,str): r='\n'.join(q.get('text','[imagen]') if q['type']!='image' else '[imagen]' for q in r)
                out.append(f'\n### Resultado{" (error)" if b.get("is_error") else ""}\n\n'+cerca(r))
    print(s[:8],n)
open('entrega/chat.md','w').write('\n'.join(out))
E
python3 $S; wc entrega/chat.md
grep -noE "[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[a-z]{2,}" entrega/chat.md | sort -t: -k2 | awk -F: '{print $2}' | uniq -c
grep -noiE "\bclave\b.{0,40}" entrega/chat.md | head -40
grep -nE "\+?51 ?9[0-9]{8}|\b9[0-9]{8}\b|sk-|ghp_|token|system-reminder" entrega/chat.md | cut -c1-160 | head
grep -n "^## 🧑" entrega/chat.md; grep -n "^# Ses" entrega/chat.md; sed -n 1,90p entrega/chat.md | cut -c1-220
```


### Resultado

`````
adf65866 12
7a45ce89 26
054aa970 171
    7340   46257  313203 entrega/chat.md
   8 billy@tailormind.io
   4 git@github.com
  12 noreply@anthropic.com
   1 [correo personal oculto]
   2 rodrigop_23@outlook.es
   1 tgit@github.com
   2 tu@correo.com
43:clave TU_CLAVE`, no desde aquí.
325:clave con la que se abre la partida.
327:clave llega por dos vías: en la respuesta y e
330:clave no se abre la partida, pero perderla no
645:clave TU_CLAVE
647:clave te llegó en tu correo de confirmación)
664:clave = nil, true, nil, nil
729:clave)
741:clave" and args[i + 1] then clave = args[i + 
911:clave no se abre la partida, pero perderla no
1964:clave con la que se abre la partida.
1966:clave llega por dos vías: en la respuesta y e
1969:clave no se abre la partida, pero perderla no
2881:clave con la que se abre la partida.
2883:clave llega por dos vías: en la respuesta y e
2886:clave no se abre la partida, pero perderla no
2965:clave TU_CLAVE
2967:clave te llegó en tu correo de confirmación)
2984:clave = nil, true, nil, nil
3049:clave)
3061:clave" and args[i + 1] then clave = args[i + 
3425:clave TU_CLAVE\n\n" ..
3426:clave te llegó al postular.", x + 14, y + 14,
7179:clave**:
7182:clave": "K7QM2F", "mensaje": "..." }
7185:clave te llega al correo**, con las instrucci
7192:clave K7QM2F
7247:clave o algún dato privado: el repositorio es
7265:clave. Ahí están también el plazo y las instr
7303:clave[^a-z]{1,4}[A-Z0-9]{5,8}\b" 054aa970*.js
7336:clave K7QM2F
7337:clave llega
1226:./skills/engineering/ask-matt/SKILL.md
1256:    "./skills/engineering/ask-matt",
1379:`setup-matt-pocock-skills` is the **run-once setup** for the engineering flow, the precondition everything else assumes rather than a step in the chain. It
2153:ask-matt
2183:?? .claude/skills/ask-matt/
11:## 🧑 Usuario · 04:40:13
961:## 🧑 Usuario · 04:41:22
2263:## 🧑 Usuario · 04:43:31
2305:## 🧑 Usuario · 04:43:43
2326:## 🧑 Usuario · 04:44:10
3817:## 🧑 Usuario · 04:50:16
3964:## 🧑 Usuario · 04:50:50
4340:## 🧑 Usuario · 04:52:40
4472:## 🧑 Usuario · 04:54:09
4770:## 🧑 Usuario · 04:57:06
4814:## 🧑 Usuario · 04:58:25
5089:## 🧑 Usuario · 04:59:31
5158:## 🧑 Usuario · 05:02:16
5210:## 🧑 Usuario · 05:02:32
5497:## 🧑 Usuario · 05:03:49
5602:## 🧑 Usuario · 05:04:53
5789:## 🧑 Usuario · 05:06:08
5861:## 🧑 Usuario · 05:08:40
5891:## 🧑 Usuario · 05:08:48
6216:## 🧑 Usuario · 05:09:47
6277:## 🧑 Usuario · 05:10:36
6418:## 🧑 Usuario · 05:11:08
6527:## 🧑 Usuario · 05:13:51
6538:## 🧑 Usuario · 05:14:32
6543:## 🧑 Usuario · 05:15:27
6904:## 🧑 Usuario · 05:17:06
6953:## 🧑 Usuario · 05:17:26
7026:## 🧑 Usuario · 05:19:29
7279:## 🧑 Usuario · 05:21:18
8:# Sesión 1: Consulta del estado del reto
958:# Sesión 2: Instalación de los skills
2323:# Sesión 3: Implementación de los requisitos
# Conversación con el agente

Exportada a Markdown desde los registros de sesión de Claude Code, que guardan cada mensaje. Están los mensajes de las dos partes, las llamadas a herramientas y sus resultados, sin resumir. No están el razonamiento inter


---

# Sesión 1: Consulta del estado del reto


## 🧑 Usuario · 04:40:13

```
<command-message>tm-reto</command-message>
<command-name>/tm-reto</command-name>
```


### Texto cargado por la herramienta · 04:40:13

````
Base directory for this skill: /Users/rodrigo/dev/postulaciones/tm-dev-challenge/.claude/skills/tm-reto

# tm-reto

El juego ya enseña los requisitos en su panel. Esto es lo mismo desde la
terminal, para cuando tu agente necesita saber en qué va la partida sin que le
dicten el enunciado a mano.

No sustituye al juego: el reloj, el goteo y la decisión viven en el servidor.

## Lo que necesitas

El identificador de la partida, que está en `.tm-run` dentro del repo del reto:
la primera línea es el `runId`.

```bash
RUN=$(head -1 .tm-run)
ENDPOINT="https://script.google.com/macros/s/AKfycbzAnxZy6WchTCI93EArs_-bHfEhOm0XoBSa7HhuLEgi6egs6KLzQ4miCovR7Y2A1GH5Ug/exec"
```

Si no existe `.tm-run`, la partida no está abierta: se abre desde el juego con
`love . --run TU@CORREO --clave TU_CLAVE`, no desde aquí.

## Qué puedes preguntar

**Estado y requisitos abiertos** — lo que ya llegó, el minuto en el que vas y
cuántos faltan por caer:

```bash
curl -sSL -G "$ENDPOINT" --data-urlencode "accion=estado" --data-urlencode "run=$RUN"
```

```json
{"ok":true,"minutos":12,"base":30,"prorroga":10,"total":8,"pendientes":4,
 "requisitos":[{"id":"R-01","titulo":"…","cuerpo":"…","tipo":"feature","minuto":0}]}
```

**La decisión del minuto 30** — cuando el juego pregunte si entregas o quieres
diez minutos más, también se puede responder desde aquí:

```bash
curl -sSL -G "$ENDPOINT" \
  --data-urlencode "accion=decidir" --data-urlencode "run=$RUN" \
  --data-urlencode "eleccion=parar" \
  --data-urlencode "motivo=tengo tres cosas terminadas y probadas; lo demás lo dejo escrito"
```

`eleccion` es `parar` o `seguir`. El motivo va en una línea y **se lee**: lo que
miramos es si encaja con lo que hay en el repositorio.

## Lo que NO vas a encontrar aquí

- **No se pueden pedir requisitos por adelantado.** El servidor solo devuelve los
  que ya se abrieron por reloj. Preguntar más veces no adelanta nada.
- **No se puede pedir más trabajo.** Los que te tocaron son los que hay.
- **No se puede volver a tirar los dados.** Abrir partida otra vez con el mismo
  correo devuelve la misma, con los mismos requisitos.

Si te pide alguna de esas tres, dile que no existe y por qué: el reto mide qué
hace con lo que le tocó, no cuánto puede conseguir pidiendo.

## Cómo usarlo bien

Cuando traigas requisitos nuevos, no los tires en bruto a la conversación.
Devuélvelos así, que es como se trabaja:

1. Qué pide, en tus palabras y en una línea.
2. Qué tocarías para hacerlo.
3. **Qué no está definido** — si algo no lo está, dilo aquí en vez de rellenarlo.
`````
