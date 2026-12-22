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

  t("saltar desde el suelo, y mantener la tecla no repite en el aire", function (esperar)
    local m = motor.nuevo()
    for _ = 1, 200 do m:actualizar(1 / 60, {}) end
    m:actualizar(1 / 60, { saltar = true })
    esperar(m.jugador.vy < 0, "el salto le da impulso hacia arriba")
    local vy = m.jugador.vy
    m:actualizar(1 / 60, { saltar = true })
    esperar(m.jugador.vy > vy, "con la tecla mantenida, en el aire no pasa nada")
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
      m.plataformas[4] = nil   -- la móvil arranca justo al lado y estorbaría
      local j, p = m.jugador, m.plataformas[2]
      local tope = caso == "derecha" and p.x - j.w or p.x + p.w
      j.x = caso == "derecha" and tope - 2 or tope + 2
      j.y = p.y - 10
      m:actualizar(1 / 60, { [caso] = true })
      esperar(j.x == tope, "hacia la " .. caso .. " se para en el canto")
    end
  end)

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
