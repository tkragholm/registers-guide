-- Sends links to sections that moved to another page on to their new place.
--
-- A page lists its moved sections in its front matter, old anchor first:
--
--   moved:
--     dod: registers/dod.qmd
--     convert-sas-to-parquet: parquet-and-fastreg.qmd#convert
--
-- A visitor who opens page.html#dod is sent to registers/dod.html. Targets are
-- relative to the page, as in a Markdown link. Links inside the guide should
-- point to the new place directly; this is for links from outside.

local function target_url(t)
  -- The value is read as Markdown, so "---" in an anchor arrives as an em dash
  -- and "--" as an en dash. Anchors have neither.
  t = pandoc.utils.stringify(t):gsub("—", "---"):gsub("–", "--")
  return (t:gsub("%.qmd(#?)", ".html%1"))
end

function Pandoc(doc)
  local moved = doc.meta.moved
  if not moved or not quarto.doc.is_format("html") then
    return doc
  end
  local pairs_js = {}
  for anchor, t in pairs(moved) do
    -- JSON, not Lua's %q: %q writes bytes outside ASCII as Lua escapes, which
    -- JavaScript reads as different characters.
    table.insert(pairs_js, quarto.json.encode(anchor) .. ":" .. quarto.json.encode(target_url(t)))
  end
  table.sort(pairs_js)
  local js = "<script>(function(){var m={" .. table.concat(pairs_js, ",") ..
    "};var h=decodeURIComponent(location.hash.slice(1));" ..
    "if(Object.prototype.hasOwnProperty.call(m,h))location.replace(m[h]);})();</script>"
  table.insert(doc.blocks, 1, pandoc.RawBlock("html", js))
  return doc
end
