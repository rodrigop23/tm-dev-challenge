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
