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

**Segundo salto**:
El único salto que el **Personaje** puede dar en el aire. Se recupera al apoyarse encima del **Suelo** o de una **Plataforma**.
_Avoid_: doble salto (son los dos juntos), salto extra
