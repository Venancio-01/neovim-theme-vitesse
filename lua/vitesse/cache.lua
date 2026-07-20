local M = {}

local cache_dir = vim.fn.stdpath 'data' .. '/vitesse'

-- Content hash of all plugin source files. Folded into the cache key so that
-- any plugin update changes the key and a stale cache is never served.
local source_digest
do
  local src_dir = debug.getinfo(1, 'S').source:sub(2):match '(.*)/'
  if src_dir and vim.fn.isdirectory(src_dir) == 1 then
    local files = vim.fs.find(function(name)
      return name:sub(-4) == '.lua'
    end, { path = src_dir, limit = math.huge })
    table.sort(files)
    local hash = 0
    for _, f in ipairs(files) do
      local fh = io.open(f, 'r')
      if fh then
        local content = fh:read '*a'
        fh:close()
        for i = 1, #content do
          hash = (hash * 31 + string.byte(content, i)) % 0x100000000
        end
      end
    end
    source_digest = string.format('%08x', hash)
  end
end
source_digest = source_digest or 'unknown'

function M.get_path()
  return cache_dir
end

local function serialize(value)
  if type(value) ~= 'table' then
    return type(value) .. ':' .. tostring(value)
  end

  local keys = {}
  for key in pairs(value) do
    table.insert(keys, key)
  end
  table.sort(keys)

  local parts = {}
  for _, key in ipairs(keys) do
    table.insert(parts, serialize(key) .. '=' .. serialize(value[key]))
  end
  return '{' .. table.concat(parts, ',') .. '}'
end

function M.get_key(config)
  local raw = serialize {
    theme = config.theme or 'auto',
    selected_theme = vim.g.vitesse_theme,
    background = vim.o.background,
    transparent = config.transparent,
    dim_inactive = config.dim_inactive,
    no_italic = config.no_italic,
    no_bold = config.no_bold,
    no_underline = config.no_underline,
    no_undercurl = config.no_undercurl,
    italics = config.italics,
    styles = config.styles,
    integrations = config.integrations,
    source_digest = source_digest,
  }
  -- simple hash
  local hash = 0
  for i = 1, #raw do
    hash = (hash * 31 + string.byte(raw, i)) % 0x100000000
  end
  return string.format('%08x', hash)
end

function M.should_skip(config)
  if config.on_colors then
    return true
  end
  if config.on_highlights then
    return true
  end
  if type(config.overrides) == 'function' then
    return true
  end
  if type(config.overrides) == 'table' and next(config.overrides) then
    return true
  end
  return false
end

function M.load(key)
  local path = cache_dir .. '/' .. key .. '.lua'
  local ok, result = pcall(dofile, path)
  if ok and type(result) == 'table' then
    return result
  end
  return nil
end

function M.save(key, groups)
  vim.fn.mkdir(cache_dir, 'p')
  local path = cache_dir .. '/' .. key .. '.lua'
  local lines = { 'return {' }
  for group, params in pairs(groups) do
    local parts = {}
    for k, v in pairs(params) do
      if type(v) == 'string' then
        table.insert(parts, k .. ' = ' .. string.format('%q', v))
      elseif type(v) == 'boolean' or type(v) == 'number' then
        table.insert(parts, k .. ' = ' .. tostring(v))
      end
    end
    local key_str = string.match(group, '^@')
        and ('[' .. string.format('%q', group) .. ']')
      or string.format('%q', group)
    table.insert(
      lines,
      '  ' .. key_str .. ' = {' .. table.concat(parts, ', ') .. '},'
    )
  end
  table.insert(lines, '}')
  local file = io.open(path, 'w')
  if file then
    file:write(table.concat(lines, '\n'))
    file:close()
  end
end

function M.clear()
  local files = vim.fn.glob(cache_dir .. '/*.lua', false, true)
  for _, f in ipairs(files) do
    os.remove(f)
  end
end

return M
