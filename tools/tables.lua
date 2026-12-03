-- tables.lua - one look and one behaviour for every table in the guide.
--
-- Every table sits in div.ref-table, which assets/tables.scss draws: a scroll
-- shadow on the edge that has more to show, a first column that does not
-- break inside a word, and a header that stays under the navbar. Tables
-- already inside a wrapper (.ref-table, .register-overview) are not wrapped
-- twice. Tables written as raw HTML are not seen by this filter; their source
-- puts them in a .ref-table div.
--
-- Pandoc writes a <colgroup> with equal widths when a pipe table has long
-- rows. The widths are removed so the browser sizes each column to its
-- content.
--
-- A column whose body cells are all plain numbers is right aligned, header
-- included. Codes are left alone: a cell with a leading zero, a cell in code
-- formatting and a column headed Code, ID or Key are not numbers.

local WRAPPERS = { ["ref-table"] = true, ["register-overview"] = true }

local function has_wrapper_class(div)
  for _, c in ipairs(div.classes) do
    if WRAPPERS[c] then return true end
  end
  return false
end

-- Whole numbers, decimals, percentages, signed values, thousands separated by
-- a comma or a space. A leading zero ("007", "01") marks a code.
local function is_number(s)
  s = s:gsub("^%s+", ""):gsub("%s+$", "")
  if s == "" then return false end
  s = s:gsub("^[%-%+\u{2212}]", "")
  s = s:gsub("%%$", "")
  if not s:match("^%d[%d,\u{00a0} ]*%.?%d*$") then return false end
  if s:match("^0%d") then return false end
  return true
end

local CODE_HEADER = { code = true, codes = true, id = true, key = true, pnr = true,
                      version = true, ["icd-10"] = true, ["icd-8"] = true }

local function only_plain_text(cell)
  for _, b in ipairs(cell.contents) do
    if b.t ~= "Plain" and b.t ~= "Para" then return false end
    for _, i in ipairs(b.content) do
      if i.t ~= "Str" and i.t ~= "Space" and i.t ~= "SoftBreak" then return false end
    end
  end
  return true
end

local function numeric_columns(tbl)
  local n = #tbl.colspecs
  local numeric, seen = {}, {}
  for i = 1, n do numeric[i] = true; seen[i] = 0 end
  local function scan(rows)
    for _, row in ipairs(rows) do
      for i, cell in ipairs(row.cells) do
        if cell.col_span > 1 or cell.row_span > 1 then
          for k = 1, n do numeric[k] = false end
          return
        end
        local text = pandoc.utils.stringify(cell.contents)
        if text ~= "" then
          seen[i] = seen[i] + 1
          if not (only_plain_text(cell) and is_number(text)) then numeric[i] = false end
        end
      end
    end
  end
  for _, body in ipairs(tbl.bodies) do
    scan(body.head)
    scan(body.body)
  end
  local head = tbl.head.rows[1]
  for i = 1, n do
    local h = head and head.cells[i] and pandoc.utils.stringify(head.cells[i].contents):lower() or ""
    if seen[i] == 0 or CODE_HEADER[h] then numeric[i] = false end
  end
  return numeric
end

local function tidy(tbl)
  local numeric = numeric_columns(tbl)
  for i, spec in ipairs(tbl.colspecs) do
    local align = spec[1]
    if numeric[i] and align == "AlignDefault" then align = "AlignRight" end
    tbl.colspecs[i] = { align, nil }
  end
  if tbl.head then
    for _, row in ipairs(tbl.head.rows) do
      for i, cell in ipairs(row.cells) do
        if numeric[i] then cell.alignment = "AlignRight" end
      end
    end
  end
  for _, body in ipairs(tbl.bodies) do
    for _, row in ipairs(body.body) do
      for i, cell in ipairs(row.cells) do
        if numeric[i] then cell.alignment = "AlignRight" end
      end
    end
  end
  return tbl
end

-- A table drawn as cards on a phone has its rows and cells set to display:
-- block, which makes some browsers drop the table from the accessibility
-- tree. The roles put it back.
local function add_roles(tbl)
  local function set(attr, role) attr.attributes["role"] = role end
  set(tbl.attr, "table")
  set(tbl.head.attr, "rowgroup")
  for _, row in ipairs(tbl.head.rows) do
    set(row.attr, "row")
    for _, cell in ipairs(row.cells) do set(cell.attr, "columnheader") end
  end
  for _, body in ipairs(tbl.bodies) do
    set(body.attr, "rowgroup")
    for _, row in ipairs(body.body) do
      set(row.attr, "row")
      for _, cell in ipairs(row.cells) do set(cell.attr, "cell") end
    end
  end
  return tbl
end

local CARD_CLASSES = { ["rg-cards"] = true }

local function has_class(div, set)
  for _, c in ipairs(div.classes) do
    if set[c] then return true end
  end
  return false
end

local walk_blocks

local function walk_block(b, inside, cards)
  if b.t == "Table" then
    b = tidy(b)
    if cards then b = add_roles(b) end
    -- A table with a caption or a cross-reference id belongs to Quarto's
    -- float handling and is left as it is.
    if not inside and #b.caption.long == 0 and b.identifier == "" then
      return pandoc.Div({ b }, pandoc.Attr("", { "ref-table" }))
    end
    return b
  elseif b.t == "Div" then
    -- A table wider than the text column scrolls inside its box, so the box
    -- must take keyboard focus.
    if has_class(b, { ["rg-wide"] = true }) then
      b.attributes["tabindex"] = "0"
      b.attributes["role"] = "region"
      b.attributes["aria-label"] = "Table, scrolls sideways"
    end
    b.content = walk_blocks(b.content, inside or has_wrapper_class(b),
                            cards or has_class(b, CARD_CLASSES))
  elseif b.t == "BlockQuote" then
    b.content = walk_blocks(b.content, inside, cards)
  elseif b.t == "BulletList" or b.t == "OrderedList" then
    for i, item in ipairs(b.content) do b.content[i] = walk_blocks(item, inside, cards) end
  end
  return b
end

walk_blocks = function(blocks, inside, cards)
  local out = pandoc.Blocks({})
  for _, b in ipairs(blocks) do out:insert(walk_block(b, inside, cards)) end
  return out
end

function Pandoc(doc)
  doc.blocks = walk_blocks(doc.blocks, false, false)
  return doc
end
