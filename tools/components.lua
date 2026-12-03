-- components.lua - callouts, code blocks and the facts grid, drawn by
-- assets/components.scss.
--
-- Callouts. Two kinds on screen: Note, for an aside, and Caution, for
-- something that gives a wrong answer or a disclosure if missed. The sources
-- keep Quarto's five kinds, mapped here:
--   note, tip                    -> note
--   warning, important, caution  -> caution
-- No icons. A callout without a title shows the kind as its label, drawn by
-- components.scss (Quarto already names the kind to screen readers when the
-- callout has a title).
--
-- Code blocks. Each block is wrapped in a div.rg-code with a header row: the
-- language and, when the block has `filename=`, the file name. Blocks without
-- a language or a file name get no header. data-lines holds the line count;
-- assets/code-blocks.js folds blocks over 40 lines behind "Show all N lines".
-- Without JavaScript, and on paper, every block shows in full.
--
-- Facts grid. A definition list in a .facts div (the key facts at the top of a
-- register page, written by tools/schema-pages.R) becomes <dl class="facts">
-- with each term and its value in one cell.

local CALLOUT_KIND = {
  note = "note",
  tip = "note",
  warning = "caution",
  important = "caution",
  caution = "caution",
}

local LANGUAGE = {
  r = "R",
  bash = "Shell",
  sh = "Shell",
  yaml = "YAML",
  text = "Text",
  html = "HTML",
  python = "Python",
  sql = "SQL",
}

-- Code blocks that Quarto turns into something else.
local SKIP = { mermaid = true, dot = true }

local function html_escape(s)
  return (s:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"):gsub('"', "&quot;"))
end

local added_script = false

local function code_block(el)
  local lang = el.classes[1]
  if lang and SKIP[lang] then return nil end
  local _, newlines = el.text:gsub("\n", "")
  local lines = newlines + 1
  local filename = el.attributes.filename
  el.attributes.filename = nil

  local parts = {}
  local label = lang and (LANGUAGE[lang] or lang:upper())
  if label then table.insert(parts, '<span class="rg-code-lang">' .. html_escape(label) .. "</span>") end
  if filename then table.insert(parts, '<span class="rg-code-file">' .. html_escape(filename) .. "</span>") end

  local content = {}
  if #parts > 0 then
    table.insert(parts, '<span class="rg-code-lines">' .. lines .. (lines == 1 and " line" or " lines") .. "</span>")
    table.insert(content, pandoc.RawBlock("html", '<div class="rg-code-head">' .. table.concat(parts) .. "</div>"))
  end
  table.insert(content, el)

  if not added_script then
    quarto.doc.add_html_dependency({
      name = "rg-code-blocks",
      version = "1.0.0",
      scripts = { { path = "../assets/code-blocks.js", afterBody = true } },
    })
    added_script = true
  end

  local classes = { "rg-code" }
  if #parts > 0 then table.insert(classes, "rg-code-headed") end
  return pandoc.Div(content, pandoc.Attr("", classes, { ["data-lines"] = tostring(lines) }))
end

local function callout(el)
  local kind = CALLOUT_KIND[el.type] or "note"
  el.type = kind
  el.icon = false
  return el
end

local function facts(div)
  if #div.content ~= 1 or div.content[1].t ~= "DefinitionList" then return nil end
  local out = pandoc.Blocks({ pandoc.RawBlock("html", '<dl class="facts">') })
  for _, item in ipairs(div.content[1].content) do
    out:insert(pandoc.RawBlock("html", "<div><dt>"))
    out:insert(pandoc.Plain(item[1]))
    out:insert(pandoc.RawBlock("html", "</dt><dd>"))
    for _, def in ipairs(item[2]) do
      for _, b in ipairs(def) do
        if b.t == "Para" then out:insert(pandoc.Plain(b.content)) else out:insert(b) end
      end
    end
    out:insert(pandoc.RawBlock("html", "</dd></div>"))
  end
  out:insert(pandoc.RawBlock("html", "</dl>"))
  return out
end

return {
  -- Quarto holds a block with filename= as its own node, which would add a
  -- second file name bar. It goes back to a plain block here, and the name
  -- goes in the header row.
  {
    DecoratedCodeBlock = function(el)
      if not quarto.doc.is_format("html") then return nil end
      local cb = el.code_block
      if not cb or cb.t ~= "CodeBlock" then return nil end
      if el.filename then cb.attributes.filename = pandoc.utils.stringify(el.filename) end
      return cb
    end,
  },
  {
    Callout = function(el)
      if not quarto.doc.is_format("html") then return nil end
      return callout(el)
    end,
    CodeBlock = function(el)
      if not quarto.doc.is_format("html") then return nil end
      return code_block(el)
    end,
    Div = function(el)
      if not quarto.doc.is_format("html") then return nil end
      if el.classes:includes("facts") then return facts(el) end
      return nil
    end,
  },
}
