--- Helpers for working with `vim.pack`, Neovim's built-in plugin manager.
---
--- To inspect plugin state and pending updates, run
---   :lua vim.pack.update(nil, { offline = true })
--- To update plugins, run
---   :lua vim.pack.update()

local M = {}

---Most plugins are hosted on GitHub, so this keeps the specs short.
---@param repo string
---@return string
function M.gh(repo) return 'https://github.com/' .. repo end

---Same as `gh`, but for Codeberg -- some plugins (e.g. leap.nvim) have
---moved their canonical source there, with GitHub left as a read-only mirror.
---@param repo string
---@return string
function M.cb(repo) return 'https://codeberg.org/' .. repo .. '.git' end

---@param name string
---@param cmd string[]
---@param cwd string
local function run_build(name, cmd, cwd)
  local result = vim.system(cmd, { cwd = cwd }):wait()
  if result.code ~= 0 then
    local stderr = result.stderr or ''
    local stdout = result.stdout or ''
    local output = stderr ~= '' and stderr or stdout
    if output == '' then output = 'No output from build command.' end
    vim.notify(('Build failed for %s:\n%s'):format(name, output), vim.log.levels.ERROR)
  end
end

---Registers the autocommand that runs build steps after a plugin is installed
---or updated. Must be called before the first `vim.pack.add`, otherwise builds
---are silently skipped on a fresh install.
---
---See `:help vim.pack-events`
function M.setup_build_hooks()
  vim.api.nvim_create_autocmd('PackChanged', {
    callback = function(ev)
      local name = ev.data.spec.name
      local kind = ev.data.kind
      if kind ~= 'install' and kind ~= 'update' then return end

      if name == 'telescope-fzf-native.nvim' and vim.fn.executable 'make' == 1 then
        run_build(name, { 'make' }, ev.data.path)
        return
      end

      if name == 'LuaSnip' then
        if vim.fn.has 'win32' ~= 1 and vim.fn.executable 'make' == 1 then run_build(name, { 'make', 'install_jsregexp' }, ev.data.path) end
        return
      end

      if name == 'nvim-treesitter' then
        if not ev.data.active then vim.cmd.packadd 'nvim-treesitter' end
        vim.cmd 'TSUpdate'
        return
      end

      if name == 'CopilotChat.nvim' and vim.fn.executable 'make' == 1 then
        run_build(name, { 'make', 'tiktoken' }, ev.data.path)
        return
      end
    end,
  })
end

return M

-- vim: ts=2 sts=2 sw=2 et
