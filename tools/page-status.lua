-- page-status.lua - shortcodes for the lines under a page's opening paragraph.
--
--   {{< code-tested >}}   the date and package versions of the last run of the
--                         page's code on synthetic data, from the status file
--                         that tools/run-on-fiktive.R writes
--
-- It prints nothing when there is no status file (a local build, a fork) or the
-- page did not pass in that run.

local STATUS_FILE = "_ignore/run-on-fiktive-status.json"
local status = nil
local status_loaded = false

local function load_status()
  if status_loaded then return status end
  status_loaded = true
  local dir = (quarto.project and quarto.project.directory) or "."
  local f = io.open(dir .. "/" .. STATUS_FILE, "r")
  if not f then return nil end
  local text = f:read("a")
  f:close()
  local ok, decoded = pcall(quarto.json.decode, text)
  if ok and type(decoded) == "table" then status = decoded end
  return status
end

local MONTHS = {
  "January", "February", "March", "April", "May", "June", "July", "August",
  "September", "October", "November", "December",
}

local function long_date(iso)
  local y, m, d = tostring(iso):match("^(%d%d%d%d)-(%d%d)-(%d%d)")
  if not y then return nil end
  return string.format("%d %s %s", tonumber(d), MONTHS[tonumber(m)], y)
end

return {
  ["code-tested"] = function()
    local st = load_status()
    if not st or type(st.pages) ~= "table" then return pandoc.Null() end
    local page = pandoc.path.filename(quarto.doc.input_file)
    for _, row in ipairs(st.pages) do
      if row.page == page then
        if row.status ~= "ran" then return pandoc.Null() end
        local date = long_date(row.date or st.date)
        if not date then return pandoc.Null() end
        local pkgs = {}
        for _, name in ipairs({ "fiktive", "fastreg" }) do
          local v = st.packages and st.packages[name]
          if v then table.insert(pkgs, name .. " " .. v) end
        end
        local line = "Last run on synthetic data: " .. date
        if #pkgs > 0 then line = line .. ", with " .. table.concat(pkgs, " and ") end
        return pandoc.Emph({ pandoc.Str(line .. ".") })
      end
    end
    return pandoc.Null()
  end,
}
