-- El encaje del nivel en la ventana. Lo demás de `pintar` se mira a ojo.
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
