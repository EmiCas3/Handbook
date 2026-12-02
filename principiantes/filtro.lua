-- filtro.lua: bloques de código, tablas y código en línea del handbook de
-- principiantes. Corre ANTES de ../scripts/handbook.lua (que maneja títulos).
--   ```cpp / ```python        -> caja de código de Felipe (etiqueta en la esquina)
--   ```entrada + ```salida    -> dos cajas lado a lado
--   ```cpp + ```python cortos (o dos ```cpp cortos) -> también lado a lado
--   ```text                   -> caja simple
--   tablas markdown           -> estilo de tablas de Felipe

local archivo = (PANDOC_STATE.input_files and PANDOC_STATE.input_files[1]) or "x"
local prefijo = archivo:gsub("[/\\%.%-]", "_")
local idx = 0
os.execute("mkdir -p _pandoc_cache")

local function guardar(texto)
  idx = idx + 1
  local nombre = string.format("_pandoc_cache/%s_%04d.verbatim", prefijo, idx)
  local f = assert(io.open(nombre, "w"))
  f:write(texto, "\n")
  f:close()
  return nombre
end

-- ---------------------------------------------------------------
-- Texto -> LaTeX
-- ---------------------------------------------------------------
local especiales = {
  ["\\"] = "\\textbackslash{}", ["{"] = "\\{", ["}"] = "\\}", ["#"] = "\\#",
  ["$"] = "\\$", ["%"] = "\\%", ["&"] = "\\&", ["_"] = "\\_",
  ["^"] = "\\^{}", ["~"] = "\\textasciitilde{}", ["<"] = "\\textless{}",
  [">"] = "\\textgreater{}",
}
local function escapar(s) return (s:gsub("[\\{}#$%%&_^~<>]", especiales)) end

-- Código en línea. Se maneja aquí porque el filtro principal escapa "\" y
-- después las llaves de "\textbackslash{}", y "\n" sale como "\{}n".
-- "\|" se vuelve "|" para poder escribir || dentro de una tabla.
function Code(el)
  local t = el.text:gsub("\\|", "|")
  return pandoc.RawInline("latex", "\\codeinline{" .. escapar(t) .. "}")
end

-- "Ejemplo" y "Errores comunes" se repiten en todos los temas: se numeran
-- igual, pero no aparecen en el índice para que se lea más limpio.
local fuera_del_indice = { ["Ejemplo"] = true, ["Errores comunes"] = true }

function Header(el)
  local texto = pandoc.utils.stringify(el)
  if el.level == 2 and fuera_del_indice[texto] then
    return pandoc.RawBlock("latex",
      "\\addtocontents{toc}{\\protect\\setcounter{tocdepth}{1}}" ..
      "\\subsection{" .. texto .. "}" ..
      "\\addtocontents{toc}{\\protect\\setcounter{tocdepth}{2}}")
  end
end

local function inlines_latex(ils)
  local out = {}
  for _, il in ipairs(ils) do
    local t = il.t
    if t == "Str" then out[#out + 1] = escapar(il.text)
    elseif t == "Space" or t == "SoftBreak" then out[#out + 1] = " "
    elseif t == "LineBreak" then out[#out + 1] = "\\newline "
    elseif t == "RawInline" then
      -- en tablas el código va en texto monoespaciado normal (sin la
      -- "pastilla"), para que pueda partirse en varias líneas
      local c = il.text:match("^\\codeinline{(.*)}$")
      out[#out + 1] = c and ("{\\ttfamily\\small " .. c .. "}") or il.text
    elseif t == "Math" then out[#out + 1] = "$" .. il.text .. "$"
    elseif t == "Strong" then out[#out + 1] = "\\textbf{" .. inlines_latex(il.content) .. "}"
    elseif t == "Emph" then out[#out + 1] = "\\emph{" .. inlines_latex(il.content) .. "}"
    elseif t == "Quoted" then out[#out + 1] = "``" .. inlines_latex(il.content) .. "''"
    elseif il.content then out[#out + 1] = inlines_latex(il.content)
    else out[#out + 1] = escapar(pandoc.utils.stringify(il)) end
  end
  return table.concat(out)
end

local function celda_latex(bloques)
  local partes = {}
  for _, b in ipairs(bloques) do
    if b.content then partes[#partes + 1] = inlines_latex(b.content) end
  end
  return table.concat(partes, " ")
end

-- Mide una celda: largo total del texto (contando el código en línea) y
-- largo del código más largo, que no se puede partir en varias líneas.
local function medir(bloques)
  local div = pandoc.Div(bloques)
  local s = pandoc.utils.stringify(div)
  local total, maximo = utf8.len(s) or #s, 0
  pandoc.walk_block(div, {
    RawInline = function(r)
      local t = r.text:match("^\\codeinline{(.*)}$")
      if t then
        t = t:gsub("\\%a+{}", "x"):gsub("\\(.)", "%1")
        local n = utf8.len(t) or #t
        total = total + n
        maximo = math.max(maximo, n)
      end
    end,
  })
  return total, maximo
end

-- ---------------------------------------------------------------
-- Tablas: mismo look que las mdtable de Felipe (encabezado y primera
-- columna en gris, líneas verticales). Si el contenido es largo, las
-- columnas se reparten el ancho de la página para que el texto se acomode.
-- ---------------------------------------------------------------
function Table(el)
  local t = el
  if pandoc.utils.to_simple_table then t = pandoc.utils.to_simple_table(el) end
  local enc, filas = t.headers, t.rows
  local n = #enc

  -- ancho de cada columna (fracción de \linewidth), proporcional a su
  -- contenido más largo, con un mínimo para que ninguna quede muy angosta
  local pesos, total, natural = {}, 0, 0
  for j = 1, n do
    local m = math.max((medir(enc[j])), 4)
    local sin_tope = m
    for _, f in ipairs(filas) do
      local t = (medir(f[j]))
      m = math.max(m, math.min(t, 45))
      sin_tope = math.max(sin_tope, t)
    end
    pesos[j] = m
    total = total + m
    natural = natural + sin_tope
  end
  local disponible, minimo = 0.86, 0.16
  local anchos, fijos, libre, peso_libre = {}, {}, disponible, total
  for _ = 1, n do       -- repartir; las columnas bajo el mínimo se fijan
    for j = 1, n do
      if not fijos[j] then anchos[j] = libre * pesos[j] / peso_libre end
    end
    local cambio = false
    for j = 1, n do
      if not fijos[j] and anchos[j] < minimo then
        fijos[j], anchos[j], cambio = true, minimo, true
        libre, peso_libre = libre - minimo, peso_libre - pesos[j]
      end
    end
    if not cambio or peso_libre <= 0 then break end
  end

  local cols = {}
  for j = 1, n do
    local tipo = "c"
    if natural > 75 then tipo = string.format("m{%.3f\\linewidth}", anchos[j]) end
    local pre = (j == 1) and "\\columncolor{headergray}" or ""
    -- columnas con texto largo: alineadas a la izquierda para leerse mejor
    local alin = (tipo ~= "c" and j > 1) and "\\raggedright" or "\\centering"
    cols[j] = ">{" .. pre .. alin .. "\\arraybackslash}" .. tipo
  end

  local l = {
    "\\begin{center}",
    "\\setlength{\\arrayrulewidth}{0.6pt}\\setlength{\\tabcolsep}{6pt}\\renewcommand{\\arraystretch}{1.25}",
    "\\begin{tabular}{|" .. table.concat(cols, "|") .. "|}",
  }
  local h = {}
  for j = 1, n do h[j] = "\\textbf{" .. celda_latex(enc[j]) .. "}" end
  l[#l + 1] = "\\rowcolor{headergray}" .. table.concat(h, " & ") .. "\\tabularnewline"
  for _, f in ipairs(filas) do
    local c = {}
    for j = 1, n do c[j] = celda_latex(f[j]) end
    l[#l + 1] = table.concat(c, " & ") .. "\\tabularnewline"
  end
  l[#l + 1] = "\\end{tabular}"
  l[#l + 1] = "\\end{center}"
  return pandoc.RawBlock("latex", table.concat(l, "\n"))
end

-- ---------------------------------------------------------------
-- Bloques de código (se procesan al final para poder juntar
-- entrada + salida en una sola fila)
-- ---------------------------------------------------------------
local comandos = {
  cpp     = "\\codigoCpp",
  python  = "\\codigoPy",
  entrada = "\\entradaInput",
  salida  = "\\salidaInput",
}

local function es(b, clase)
  return b and b.t == "CodeBlock" and b.classes[1] == clase
end

-- ¿Cabe en media página? (pocas líneas y cortas)
local function corto(b)
  local lineas, ancho = 0, 0
  for l in (b.text .. "\n"):gmatch("(.-)\n") do
    lineas = lineas + 1
    ancho = math.max(ancho, utf8.len(l) or #l)
  end
  return lineas <= 8 and ancho <= 40
end

function Pandoc(doc)
  local nuevos, i = {}, 1
  local bs = doc.blocks
  while i <= #bs do
    local b = bs[i]
    if es(b, "cpp") and es(bs[i + 1], "python") and corto(b) and corto(bs[i + 1]) then
      nuevos[#nuevos + 1] = pandoc.RawBlock("latex",
        "\\cppPy{" .. guardar(b.text) .. "}{" .. guardar(bs[i + 1].text) .. "}")
      i = i + 2
    elseif es(b, "cpp") and es(bs[i + 1], "cpp") and corto(b) and corto(bs[i + 1]) then
      nuevos[#nuevos + 1] = pandoc.RawBlock("latex",
        "\\cppCpp{" .. guardar(b.text) .. "}{" .. guardar(bs[i + 1].text) .. "}")
      i = i + 2
    elseif es(b, "entrada") and es(bs[i + 1], "salida") then
      nuevos[#nuevos + 1] = pandoc.RawBlock("latex",
        "\\entradaSalida{" .. guardar(b.text) .. "}{" .. guardar(bs[i + 1].text) .. "}")
      i = i + 2
    else
      if b.t == "CodeBlock" then
        local cmd = comandos[b.classes[1] or ""] or "\\textoInput"
        b = pandoc.RawBlock("latex", cmd .. "{" .. guardar(b.text) .. "}")
      end
      nuevos[#nuevos + 1] = b
      i = i + 1
    end
  end
  doc.blocks = nuevos
  return doc
end
