-- page-anatomy.lua - the top and the end of a page, built from the sidebar.
--
-- Page header. Quarto's own title block (#title-block-header) is hidden by
-- assets/components.scss on pages that get this header, so the two never show
-- together. The header holds, in this order:
--   eyebrow   where the page sits: "Build the study · Step 10 of 14". Read from
--             the sidebar in _quarto.yml, so it follows a page that moves. A
--             page outside the sidebar names the entry it belongs under with
--             `sidebar-parent:` in its front matter (the register pages do).
--   title     the page title, as an h1
--   lede      the subtitle
--   meta      one line: the date, the code status and "What this means". The
--             code status is the .page-status div from includes/_code-status*,
--             lifted out of the body; its full text sits in the fold behind
--             "What this means". The div's `kind` picks the short label.
-- A page opts out with `page-header: false` in its front matter.
--
-- At a glance. The .page-aims div ("You will be able to:", "You need first:",
-- "Next:") becomes a panel of three labelled rows. The text is not changed.
--
-- Step cards. A numbered step page ends with Previous and Next cards that go to
-- the step before and after it. Other pages keep Quarto's page navigation
-- (sidebar neighbours), which components.scss draws as the same cards.
--
-- The sidebar is read line by line rather than as YAML, because Lua has no
-- YAML reader here. It expects the layout _quarto.yml uses: one entry per
-- "- section:", "- text:" or "- page.qmd" line, an optional "href:" line under
-- it, and nesting by indentation. A step is an entry whose text starts with a
-- number ("10 - Build your study population", "10. ...", "10 ...").

-- DRAFT for Sara: the short labels below are new wording, each a summary of
-- the full text in its includes/_code-status*.qmd file.
local STATUS_LABEL = {
  ["tested"] = { "Code run on synthetic data", "ok" },
  ["not-at-dst"] = { "Code run on synthetic data, not yet on a DST project", "warn" },
  ["dst-only"] = { "Code needs DST's machines, not run on synthetic data", "none" },
  ["new"] = { "Code checked on small made-up tables only", "warn" },
}

-- DRAFT for Sara: the row labels of the At a glance panel.
local GLANCE_LABEL = {
  ["You will be able to"] = "You will",
  ["You need first"] = "First",
  ["Next"] = "Then",
}

local project_dir = (quarto.project and quarto.project.directory) or "."

-- Sidebar ---------------------------------------------------------------------

local function unquote(s)
  s = s:gsub("%s+$", "")
  local q = s:sub(1, 1)
  if (q == '"' or q == "'") and s:sub(-1) == q then return s:sub(2, -2) end
  return (s:gsub("%s+#.*$", ""))
end

local function read_sidebar()
  local f = io.open(project_dir .. "/_quarto.yml", "r")
  if not f then return nil end
  local roots, stack, inside, sidebar_indent = {}, {}, false, nil
  local last = nil
  for line in f:lines() do
    local indent = #line:match("^(%s*)")
    local body = line:sub(indent + 1)
    if not inside then
      if body:match("^sidebar:%s*$") then inside, sidebar_indent = true, indent end
    elseif body ~= "" and body:sub(1, 1) ~= "#" then
      if indent <= sidebar_indent then break end
      local key, value = body:match("^%-%s+([%w%-]+):%s*(.*)$")
      local file = body:match("^%-%s+([^:%s]+%.qmd)%s*$")
      if key or file then
        local node = { indent = indent, children = {} }
        if file then node.href = file
        elseif key == "section" or key == "text" then node.text = unquote(value)
        elseif key == "href" then node.href = unquote(value)
        else node.root = true end
        while #stack > 0 and stack[#stack].indent >= indent do table.remove(stack) end
        if #stack > 0 then
          node.parent = stack[#stack]
          table.insert(stack[#stack].children, node)
        else
          table.insert(roots, node)
        end
        table.insert(stack, node)
        last = node
      else
        local href = body:match("^href:%s*(.+)$")
        if href and last and indent == last.indent + 2 then last.href = unquote(href) end
      end
    end
  end
  f:close()
  return roots
end

local function step_of(node)
  if not node.text then return nil end
  local n, rest = node.text:match("^%s*(%d+)%s*[%.:%-–—·]?%s+(.+)$")
  if n then return tonumber(n), rest end
  return nil
end

local function stage_name(text)
  return (text:gsub("%s*·%s*[%d%-–]+%s*$", ""))
end

local title_cache = {}
local function page_title(href)
  if title_cache[href] ~= nil then return title_cache[href] end
  local t = false
  local f = io.open(project_dir .. "/" .. href, "r")
  if f then
    local n = 0
    for line in f:lines() do
      n = n + 1
      local v = line:match("^title:%s*(.+)$")
      if v then t = unquote(v); break end
      if n > 1 and line:match("^%-%-%-%s*$") then break end
    end
    f:close()
  end
  title_cache[href] = t
  return t or nil
end

-- Every entry in sidebar order, and the step pages in study order. A step
-- section without a page of its own counts each page under it as that step.
local function index_sidebar(roots)
  local entries, steps, max_step = {}, {}, 0
  local function walk(node)
    if not node.root then table.insert(entries, node) end
    local n, name = step_of(node)
    if n then
      max_step = math.max(max_step, n)
      if node.href then
        table.insert(steps, { n = n, href = node.href, title = name })
      else
        for _, child in ipairs(node.children) do
          if child.href then
            table.insert(steps, { n = n, href = child.href, title = child.text or page_title(child.href) or name })
          end
        end
      end
    end
    for _, child in ipairs(node.children) do walk(child) end
  end
  for _, r in ipairs(roots) do walk(r) end
  return entries, steps, max_step
end

-- Paths -------------------------------------------------------------------------

local function this_page()
  local input = quarto.doc.input_file
  local rel = pandoc.path.make_relative(input, project_dir)
  return (rel:gsub("^%./", ""))
end

-- A link target for href (relative to the project) from the current page.
local function from_here(href, ext)
  local depth = select(2, this_page():gsub("/", ""))
  local target = href
  if ext == "html" then target = target:gsub("%.qmd$", ".html") end
  return string.rep("../", depth) .. target
end

-- Eyebrow -----------------------------------------------------------------------

local SEP = " · "

local function find_entry(entries, href)
  for _, e in ipairs(entries) do
    if e.href == href then return e end
  end
  return nil
end

local function ancestors(node)
  local chain = {}
  local p = node
  while p and not p.root do table.insert(chain, 1, p); p = p.parent end
  return chain
end

-- A page outside the sidebar names the entry it belongs under with
-- `sidebar-parent:` (the register pages: register-reference.qmd).
local function eyebrow_under(entries, parent_href)
  local parent = find_entry(entries, parent_href)
  if not parent then return nil end
  local chain = ancestors(parent)
  local top = chain[1]
  if not top.text then return nil end
  local inl = pandoc.Inlines({ pandoc.Str(stage_name(top.text)) })
  if parent ~= top then
    inl:insert(pandoc.Str(SEP))
    inl:insert(pandoc.Link(parent.text or page_title(parent.href) or parent.href, from_here(parent.href)))
  end
  return inl
end

local function eyebrow_from_sidebar(entries, steps, max_step)
  local here = this_page()
  local node = find_entry(entries, here)
  if not node then return nil end
  local chain = ancestors(node)
  local top = chain[1]
  if top == node or not top.text then return nil end

  local inl = pandoc.Inlines({ pandoc.Str(stage_name(top.text)) })
  local function add(parts)
    inl:insert(pandoc.Str(SEP))
    inl:extend(parts)
  end

  -- Is this page a step page?
  for _, s in ipairs(steps) do
    if s.href == here then
      add({ pandoc.Str("Step " .. s.n .. " of " .. max_step) })
      return inl
    end
  end

  local parent = chain[#chain - 1]
  local step_node = nil
  for i = #chain - 1, 1, -1 do
    if step_of(chain[i]) then step_node = chain[i]; break end
  end
  if step_node then
    local n, name = step_of(step_node)
    local first = step_node.href
    if not first then
      for _, s in ipairs(steps) do if s.n == n then first = s.href; break end end
    end
    local label = "Step " .. n
    if parent == step_node then label = label .. ": " .. name end
    if first then
      add({ pandoc.Link(label, from_here(first)) })
    else
      add({ pandoc.Str(label) })
    end
    if parent ~= step_node and parent.text then
      if parent.href then add({ pandoc.Link(parent.text, from_here(parent.href)) })
      else add({ pandoc.Str(parent.text) }) end
    end
  elseif parent ~= top and parent.text then
    if parent.href then add({ pandoc.Link(parent.text, from_here(parent.href)) })
    else add({ pandoc.Str(parent.text) }) end
  end
  return inl
end

-- Blocks --------------------------------------------------------------------------

local function html_inlines(inlines)
  local html = pandoc.write(pandoc.Pandoc({ pandoc.Plain(inlines) }), "html")
  return (html:gsub("%s+$", ""))
end

local function status_meta(div)
  local kind = div.attributes.kind or "tested"
  local label = STATUS_LABEL[kind]
  local items = pandoc.Blocks({})
  if label then
    items:insert(pandoc.RawBlock("html",
      '<span class="rg-status rg-status-' .. label[2] .. '">' .. label[1] .. "</span>"))
    items:insert(pandoc.RawBlock("html",
      '<details class="rg-status-more"><summary>What this means</summary><div class="rg-status-text">'))
    items:extend(div.content)
    items:insert(pandoc.RawBlock("html", "</div></details>"))
  else
    -- No short label (the register pages): the text itself is the meta item.
    items:insert(pandoc.Div(div.content, pandoc.Attr("", { "rg-status-plain" })))
  end
  return items
end

local function page_header(meta, eyebrow, status_div)
  local blocks = pandoc.Blocks({ pandoc.RawBlock("html", '<header class="rg-head">') })
  if eyebrow and #eyebrow > 0 then
    blocks:insert(pandoc.Div({ pandoc.Plain(eyebrow) }, pandoc.Attr("", { "rg-eyebrow" })))
  end
  blocks:insert(pandoc.RawBlock("html", '<h1 class="title">' .. html_inlines(meta.title) .. "</h1>"))
  if meta.subtitle then
    blocks:insert(pandoc.RawBlock("html", '<p class="rg-lede">' .. html_inlines(meta.subtitle) .. "</p>"))
  end
  local line = pandoc.Blocks({})
  if meta.date then
    line:insert(pandoc.RawBlock("html",
      '<span class="rg-updated">Updated ' .. html_inlines(meta.date) .. "</span>"))
  end
  if status_div then line:extend(status_meta(status_div)) end
  if #line > 0 then
    blocks:insert(pandoc.Div(line, pandoc.Attr("", { "rg-meta" })))
  end
  blocks:insert(pandoc.RawBlock("html", "</header>"))
  return blocks
end

local function glance(div)
  local rows = {}
  for _, b in ipairs(div.content) do
    if b.t ~= "Para" or #b.content == 0 or b.content[1].t ~= "Strong" then return nil end
    local lead = pandoc.utils.stringify(b.content[1]):gsub("%s*:%s*$", "")
    local label = GLANCE_LABEL[lead]
    if not label then return nil end
    local rest = pandoc.Inlines({ table.unpack(b.content, 2) })
    while #rest > 0 and (rest[1].t == "Space" or rest[1].t == "SoftBreak") do rest:remove(1) end
    table.insert(rows, { pandoc.Inlines(label), { pandoc.Plain(rest) } })
  end
  if #rows == 0 then return nil end
  return pandoc.Div({
    pandoc.Div({ pandoc.Plain("At a glance") }, pandoc.Attr("", { "rg-glance-title" })),
    pandoc.DefinitionList(rows),
  }, pandoc.Attr(div.identifier, { "page-aims", "rg-glance" }))
end

local function escape(s)
  return (s:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"):gsub('"', "&quot;"))
end

local function step_cards(steps)
  local here = this_page()
  for i, s in ipairs(steps) do
    if s.href == here then
      local function card(t, side, word)
        if not t then return "" end
        return '<a href="' .. escape(from_here(t.href, "html")) .. '" class="rg-step-' .. side ..
          '"><span class="rg-nav-label">' .. word .. " · Step " .. t.n ..
          '</span> <span class="rg-nav-title">' .. escape(t.title) .. "</span></a>"
      end
      -- Not Quarto's .page-navigation classes: Quarto rewrites the first
      -- element with those to its own previous and next page.
      return pandoc.RawBlock("html",
        '<nav class="rg-step-nav" aria-label="Previous and next step">' ..
        card(steps[i - 1], "previous", "Previous") .. card(steps[i + 1], "next", "Next") .. "</nav>")
    end
  end
  return nil
end

-- Filter ------------------------------------------------------------------------

function Pandoc(doc)
  if not quarto.doc.is_format("html") then return doc end
  local meta = doc.meta
  if meta["page-header"] == false or not meta.title then return doc end
  if this_page() == "index.qmd" then return doc end

  local roots = read_sidebar() or {}
  local entries, steps, max_step = index_sidebar(roots)

  local blocks = pandoc.Blocks({})
  local status_div = nil
  local seen_h2 = false
  for _, b in ipairs(doc.blocks) do
    if b.t == "Header" and b.level <= 2 then seen_h2 = true end
    if not seen_h2 and not status_div and b.t == "Div" and b.classes:includes("page-status") then
      status_div = b
    elseif b.t == "Div" and b.classes:includes("page-aims") then
      blocks:insert(glance(b) or b)
    else
      blocks:insert(b)
    end
  end

  local eyebrow = eyebrow_from_sidebar(entries, steps, max_step)
  if not eyebrow and meta["sidebar-parent"] then
    eyebrow = eyebrow_under(entries, pandoc.utils.stringify(meta["sidebar-parent"]))
  end
  local head = page_header(meta, eyebrow, status_div)
  for i = #head, 1, -1 do blocks:insert(1, head[i]) end

  local cards = step_cards(steps)
  if cards then blocks:insert(cards) end

  doc.blocks = blocks
  return doc
end
