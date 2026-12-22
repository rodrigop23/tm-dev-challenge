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
