-- Used by setup-nvim. Exits with 1 if a plugin is missing or is not at the
-- commit in the lockfile that DOTFILES_LOCK names.
local ok, err = pcall(function()
  local lock = vim.json.decode(table.concat(vim.fn.readfile(vim.env.DOTFILES_LOCK), "\n"))
  local plugins = require("lazy.core.config").plugins
  assert(plugins.LazyVim, "LazyVim is not loaded")

  local problems = {}
  for name, plugin in pairs(plugins) do
    if not plugin._.is_local then
      local info = require("lazy.manage.git").info(plugin.dir)
      local want = lock[name] and lock[name].commit
      if not plugin._.installed or not info or not info.commit then
        table.insert(problems, name .. " is not installed")
      elseif want and info.commit ~= want then
        table.insert(problems, name .. " is at " .. info.commit .. ", not " .. want)
      end
    end
  end
  table.sort(problems)
  assert(#problems == 0, table.concat(problems, "\n"))
end)

if not ok then
  io.stderr:write("Neovim plugin check failed:\n" .. tostring(err) .. "\n")
  vim.cmd("cquit 1")
end
vim.cmd("qall!")
