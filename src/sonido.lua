--[[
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
