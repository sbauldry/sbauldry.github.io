-- PDF only: hand the CV's date, contact and dated-row markup to cv-pdf.typ
local function raw(s) return pandoc.RawBlock("typst", s) end

function Div(d)
  if d.classes:includes("cv-date") then
    return { raw("#cv-date["), d, raw("]") }
  elseif d.classes:includes("cv-contact") then
    return { raw("#cv-contact(["), d.content[1], raw("], ["), d.content[2], raw("])") }
  end
end

function DefinitionList(dl)
  local out = pandoc.List()
  for _, item in ipairs(dl.content) do
    local sub = false
    pandoc.Div(item[2][1]):walk({
      Span = function(s) if s.classes:includes("sub") then sub = true end end
    })
    out:insert(raw("#cv-row(sub: " .. tostring(sub) .. ")["))
    out:insert(pandoc.Plain(item[1]))
    out:insert(raw("]["))
    out:extend(item[2][1])
    out:insert(raw("]"))
  end
  return out
end
