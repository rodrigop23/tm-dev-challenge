-- El encaje del nivel en la ventana y el contraste. Lo demás se mira a ojo.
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
