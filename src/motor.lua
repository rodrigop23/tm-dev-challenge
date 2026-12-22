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
    -- La móvil: va y vuelve entre `desde` y `hasta`, a `vx` px/s.
    { x = 420, y = m.alto - 130, w = 120, h = 18, vx = 80, desde = 420, hasta = 800 },
  }
  m.eventos = {}
  m.inicio = { x = m.jugador.x, y = m.jugador.y }
  return m
end

-- Con una pizca de margen: la plataforma móvil está en posiciones no enteras, y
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
        self.rozando = true
        local x = j.x
        self:arrastrar(sentido > 0 and p.x + p.w - j.x or p.x - j.w - j.x, p)
        if solapan(j, p) then j.x, p.x = x, antes end
      end
    end
  end
end

--- Un paso de simulación. `entrada` es { izquierda, derecha, saltar }.
function motor:actualizar(dt, entrada)
  local j = self.jugador
  entrada = entrada or {}

  -- Lo que pasa en este paso: `salto`, `cabeza` o `lado`. Es para quien pinta o
  -- hace sonar; el motor no lo usa.
  self.eventos = {}
  local rozaba = self.rozando
  self.rozando = false

  -- Primero las plataformas: el personaje parte de donde lo han dejado.
  self:moverPlataformas(dt)

  j.vx = 0
  if entrada.izquierda then j.vx = -VELOCIDAD end
  if entrada.derecha then j.vx = VELOCIDAD end
  if entrada.saltar and j.enSuelo then
    j.vy = -IMPULSO
    j.enSuelo = false
    self.eventos.salto = true
  end

  j.vy = j.vy + GRAVEDAD * dt

  -- Se mueve un eje cada vez: así una colisión en X no se come la de Y, que es
  -- de donde salen los bugs de atravesar esquinas.
  j.x = j.x + j.vx * dt
  for _, p in ipairs(self.plataformas) do
    if solapan(j, p) then
      if j.vx > 0 then j.x = p.x - j.w elseif j.vx < 0 then j.x = p.x + p.w end
      self.rozando = true
    end
  end
  -- Solo al llegar: seguir empujando contra el costado no es otro golpe.
  if self.rozando and not rozaba then self.eventos.lado = true end

  j.y = j.y + j.vy * dt
  j.enSuelo = false
  for _, p in ipairs(self.plataformas) do
    if solapan(j, p) then
      if j.vy > 0 then
        j.y = p.y - j.h
        j.vy = 0
        j.enSuelo = true
        j.apoyo = p
      elseif j.vy < 0 then
        j.y = p.y + p.h
        j.vy = 0
        self.eventos.cabeza = true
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
