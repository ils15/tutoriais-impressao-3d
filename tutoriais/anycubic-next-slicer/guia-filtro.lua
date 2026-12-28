-- guia-filtro.lua — identidade visual do guia Anycubic Next Slicer
-- Não altera o texto: só a apresentação.
--  * blockquotes "> **Rótulo:** ..." viram caixas (Dica / Atenção / Exemplo / Nota)
--  * parágrafos "**Exemplo...:** ..." viram caixas de exemplo
--  * fichas do cap. 11 ("## 11.N ...") viram cartões problema/solução
--  * entradas do Apêndice A ("### nome") viram cartões de parâmetro
--  * cabeçalhos de tabelas ganham texto branco e negrito
--    (o fundo azul-marinho vem de header.tex, via \toprule + \rowcolor)

local function raw(s) return pandoc.RawBlock("latex", s) end
local function raw_inline(s) return pandoc.RawInline("latex", s) end

local function esc(s)
  s = s:gsub("\\", "\\textbackslash{}")
  s = s:gsub("([#$%%&_{}])", "\\%1")
  s = s:gsub("%^", "\\textasciicircum{}")
  s = s:gsub("~", "\\textasciitilde{}")
  return s
end

local function str(inlines)
  return pandoc.utils.stringify(inlines)
end

-- ---------- classificação de blockquote pelo primeiro Strong ----------
local function classify_quote(t)
  if t:match("^Atenção") then return "warnbox", "Atenção" end
  if t:match("^Cuidado") then return "warnbox", "Atenção" end
  if t:match("^Nunca") then return "warnbox", "Atenção" end
  if t:match("^Erro comum") or t:match("^O erro mais comum") then return "warnbox", "Atenção" end
  if t:match("^Não lixe") then return "warnbox", "Atenção" end
  if t:match("^Dica") then return "tipbox", "Dica" end
  if t:match("^Faça backup") then return "tipbox", "Dica" end
  if t:match("^Detalhe prático") then return "tipbox", "Dica" end
  if t:match("^Na prática") then return "exbox", "Na prática" end
  if t:match("^Regra de ouro") then return "exbox", "Regra de ouro" end
  if t:match("^Regra de bolso") then return "exbox", "Regra de bolso" end
  if t:match("^Regra prática") then return "exbox", "Regra prática" end
  if t:match("^Teste") then return "exbox", "Teste" end
  if t:match("^Depois dos 7 dias") then return "exbox", "Na prática" end
  return "notebox", "Nota"
end

-- ---------- recolore rótulos em negrito dentro de cartões ----------
-- mapa: texto exato do Strong -> cor
local LABEL_COLORS = {
  ["Você vê:"] = "ocred",
  ["Causa provável:"] = "ocamber",
  ["Faça:"] = "ocgreen",
  ["Típico:"] = "ocgreen",
  ["Mexer:"] = "ocnavy",
  ["Como usar:"] = "ocnavy",
  ["Aviso:"] = "ocamber",
}

local function recolor_inlines(inlines)
  local out = {}
  for _, el in ipairs(inlines) do
    if el.t == "Strong" then
      local txt = str(el.content)
      local color = LABEL_COLORS[txt]
      if color then
        out[#out + 1] = raw_inline("\\textcolor{" .. color .. "}{\\textbf{" .. esc(txt) .. "}}")
      else
        out[#out + 1] = el
      end
    else
      out[#out + 1] = el
    end
  end
  return out
end

local function recolor_block(b)
  if b.t == "Para" or b.t == "Plain" then
    b.content = recolor_inlines(b.content)
  end
  return b
end

-- ---------- blockquote -> caixa ----------
local function convert_quote(b)
  local content = b.content
  local first = content[1]
  if not first or first.t ~= "Para" then return nil end
  local inl = first.content
  if #inl == 0 or inl[1].t ~= "Strong" then return nil end
  local label = str(inl[1].content)
  local env, title = classify_quote(label)
  -- rótulo puro ("Atenção:") sai do corpo e vira título da caixa;
  -- frase completa ("Regra de ouro: fatiar é grátis...") fica no corpo
  if label:sub(-1) == ":" then
    local new_inl = {}
    for k = 2, #inl do new_inl[#new_inl + 1] = inl[k] end
    if new_inl[1] and new_inl[1].t == "Space" then
      local tmp = {}
      for k = 2, #new_inl do tmp[#tmp + 1] = new_inl[k] end
      new_inl = tmp
    end
    first.content = new_inl
  end
  local res = { raw("\\begin{" .. env .. "}{" .. esc(title) .. "}") }
  for _, blk in ipairs(content) do res[#res + 1] = blk end
  res[#res + 1] = raw("\\end{" .. env .. "}")
  return res
end

-- ---------- parágrafo "**Exemplo...:** ..." -> caixa de exemplo ----------
local function convert_exemplo(b)
  local inl = b.content
  if #inl == 0 or inl[1].t ~= "Strong" then return nil end
  local label = str(inl[1].content)
  if not label:match("^Exemplo") then return nil end
  local title = label:gsub(":$", "")
  local new_inl = {}
  for k = 2, #inl do new_inl[#new_inl + 1] = inl[k] end
  if new_inl[1] and new_inl[1].t == "Space" then
    local tmp = {}
    for k = 2, #new_inl do tmp[#tmp + 1] = new_inl[k] end
    new_inl = tmp
  end
  b.content = new_inl
  return { raw("\\begin{exbox}{" .. esc(title) .. "}"), b, raw("\\end{exbox}") }
end

-- ---------- tabela: cabeçalho com texto branco e negrito ----------
local function color_table_head(tbl)
  local head = tbl.head
  if head and head.rows then
    for _, row in ipairs(head.rows) do
      for _, cell in ipairs(row.cells) do
        for _, blk in ipairs(cell.contents) do
          if (blk.t == "Plain" or blk.t == "Para") and #blk.content > 0 then
            local new = { raw_inline("\\textcolor{white}{\\textbf{") }
            for _, x in ipairs(blk.content) do new[#new + 1] = x end
            new[#new + 1] = raw_inline("}}")
            blk.content = new
          end
        end
      end
    end
  end
  return tbl
end

local function is_illustration(b)
  return b.t == "Para" and str(b.content):match("^%[ILUSTRAÇÃO:")
end

-- parágrafo que é (só) uma imagem: também fica fora do cartão —
-- uma figura dentro de um tcolorbox quebra o LaTeX
-- ("! LaTeX Error: Not in outer par mode", run 52279581174).
-- No Pandoc, um parágrafo com só uma imagem vira bloco Figure,
-- não Para — por isso o teste precisa cobrir os dois.
local function is_image_para(b)
  if b.t == "Figure" then return true end
  if b.t ~= "Para" then return false end
  for _, el in ipairs(b.content) do
    if el.t == "Image" then return true end
  end
  return false
end

-- ---------- filtro principal (só blocos de nível superior) ----------
function Blocks(blocks)
  local out = {}
  local in_appendix = false
  local card = nil -- {env="problemabox"|"parambox"}

  local function close_card()
    if card then
      out[#out + 1] = raw("\\end{" .. card.env .. "}")
      card = nil
    end
  end

  for _, b in ipairs(blocks) do
    if b.t == "Header" then
      local txt = str(b.content)
      if b.level == 1 and txt:match("^Apêndice A") then
        close_card()
        in_appendix = true
        out[#out + 1] = b
      elseif b.level == 2 and txt:match("^11%.%d+") then
        -- nova ficha de problema: fecha o cartão anterior e abre outro
        close_card()
        card = { env = "problemabox" }
        out[#out + 1] = raw("\\begin{problemabox}{" .. esc(txt) .. "}")
      elseif b.level == 3 and in_appendix then
        -- nova entrada de parâmetro: fecha o cartão anterior e abre outro
        close_card()
        card = { env = "parambox" }
        out[#out + 1] = raw("\\begin{parambox}{" .. esc(txt) .. "}")
      elseif card ~= nil then
        close_card()
        if b.level == 2 and txt:match("^Como continuar aprendendo") then
          in_appendix = false
        end
        out[#out + 1] = b
      else
        out[#out + 1] = b
      end
    elseif b.t == "HorizontalRule" then
      if not card then out[#out + 1] = b end
      -- dentro de um cartão, o separador some (o cartão já separa)
    elseif card ~= nil and (is_illustration(b) or is_image_para(b)) then
      -- marcador de imagem: fica fora do cartão (evita overflow da imagem)
      close_card()
      out[#out + 1] = b
    elseif card ~= nil then
      out[#out + 1] = recolor_block(b)
    elseif b.t == "BlockQuote" then
      local res = convert_quote(b)
      if res then
        for _, x in ipairs(res) do out[#out + 1] = x end
      else
        out[#out + 1] = b
      end
    elseif b.t == "Para" then
      local res = convert_exemplo(b)
      if res then
        for _, x in ipairs(res) do out[#out + 1] = x end
      elseif in_appendix then
        out[#out + 1] = recolor_block(b)
      else
        out[#out + 1] = b
      end
    elseif b.t == "Table" then
      out[#out + 1] = color_table_head(b)
    else
      out[#out + 1] = b
    end
  end
  close_card()
  return out
end
