-- LazyVim spec: use the Kobe Harbor colorscheme while that Omarchy theme is active.
-- Omarchy never loads Lua from an installed theme, so copy this file to
-- ~/.config/nvim/lua/plugins/kobe-harbor.lua to opt in.
local dir = vim.fn.expand("~/.config/omarchy/themes/kobe-harbor")
if vim.fn.filereadable(dir .. "/colors/kobe-harbor.lua") == 0 then
  return {}
end

local function active()
  local file = vim.fn.expand("~/.local/state/omarchy/current/theme.name")
  local ok, lines = pcall(vim.fn.readfile, file)
  return ok and lines[1] == "kobe-harbor"
end

return {
  {
    dir = dir,
    name = "kobe-harbor",
    lazy = false,
    priority = 1001,
    init = function()
      vim.api.nvim_create_autocmd("ColorScheme", {
        pattern = "aether",
        -- Neovim ignores :colorscheme while another one is still loading
        callback = vim.schedule_wrap(function()
          if active() then
            vim.cmd.colorscheme("kobe-harbor")
            -- Put back the transparent background that Omarchy's setup applies
            local transparency = vim.fn.stdpath("config") .. "/plugin/after/transparency.lua"
            if vim.fn.filereadable(transparency) == 1 then
              vim.cmd.source(transparency)
            end
          end
        end),
      })
    end,
  },
}
