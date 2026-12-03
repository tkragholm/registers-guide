-- page-status.lua - shortcodes for the code status of a page.
--
-- Both are used inside the .page-status div of includes/_code-status*.qmd.
-- tools/page-anatomy.lua lifts that div into the line under the page title,
-- behind "What this means".
--
--   {{< code-tested >}}   the date and package versions of the last run of the
--                         page's code on synthetic data, from the status file
--                         that tools/run-on-fiktive.R writes
--   {{< review-line >}}   who checked the page and when, from the front-matter
--                         fields reviewed-by, reviewed-on and reviewed-against
--
-- Each prints nothing when its data is missing: no status file (a local build,
-- a fork), the page not passing in that run, or no review fields on the page.
-- The website build writes {"unavailable": true} when it cannot download the
-- latest result (none yet, or deleted after the artifact's 90 days). Then
-- code-tested says so, so that a missing date is not mistaken for a page that
-- was never tested. A result older than STALE_DAYS says how old it is.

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

-- "2027-03" becomes "March 2027", "2027-03-15" becomes "15 March 2027".
local function review_date(value)
  local y, m = value:match("^(%d%d%d%d)-(%d%d)$")
  if y and tonumber(m) >= 1 and tonumber(m) <= 12 then
    return "in " .. MONTHS[tonumber(m)] .. " " .. y
  end
  local day = long_date(value)
  if day then return "on " .. day end
  return "in " .. value
end

local STALE_DAYS = 21

local function days_since(iso)
  local y, m, d = tostring(iso):match("^(%d%d%d%d)-(%d%d)-(%d%d)")
  if not y then return nil end
  local then_ = os.time({ year = tonumber(y), month = tonumber(m), day = tonumber(d), hour = 12 })
  return math.floor((os.time() - then_) / 86400)
end

local function text_of(value)
  if value == nil then return nil end
  local s = pandoc.utils.stringify(value)
  if s == "" then return nil end
  return s
end

return {
  ["code-tested"] = function()
    local st = load_status()
    if st and st.unavailable then
      return pandoc.Emph({ pandoc.Str("No recent result is available for the last run of this page's code on synthetic data.") })
    end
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
        local age = days_since(row.date or st.date)
        if age and age > STALE_DAYS then
          line = line .. ". That was " .. age .. " days ago"
        end
        return pandoc.Emph({ pandoc.Str(line .. ".") })
      end
    end
    return pandoc.Null()
  end,

  ["review-line"] = function(args, kwargs, meta)
    local by = text_of(meta["reviewed-by"])
    local on = text_of(meta["reviewed-on"])
    if not by and not on then return pandoc.Null() end
    local line = "Reviewed"
    if by then line = line .. " by " .. by end
    if on then line = line .. " " .. review_date(on) end
    local against = text_of(meta["reviewed-against"])
    if against then line = line .. ", against " .. against end
    return pandoc.Emph({ pandoc.Str(line .. ".") })
  end,
}
