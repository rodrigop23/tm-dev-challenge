-- Silenciar. Cómo suena cada cosa hay que oírlo.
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
