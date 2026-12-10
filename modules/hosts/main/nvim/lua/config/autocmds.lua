-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

-- Keep window backgrounds transparent. Colorschemes reset highlights, so clear
-- the background of the relevant groups now and again whenever one is applied.
local transparent_hl = {
  "Normal",
  "NormalNC",
  "NormalFloat",
  "FloatBorder",
  "SignColumn",
  "LineNr",
  "CursorLineNr",
  "CursorLine",
  "FoldColumn",
  "EndOfBuffer",
  "Pmenu",
  "PmenuSel",
  "StatusLine",
  "StatusLineNC",
  "TabLine",
  "TabLineFill",
  "TabLineSel",
}

local function make_transparent()
  for _, hl in ipairs(transparent_hl) do
    local ok, current = pcall(vim.api.nvim_get_hl, 0, { name = hl, link = false })
    if ok then
      -- Omitting bg when setting a highlight leaves it transparent while
      -- preserving the colorscheme's foreground and other attributes.
      current.bg = nil
      current.default = nil
      vim.api.nvim_set_hl(0, hl, current)
    end
  end
end

make_transparent()
vim.api.nvim_create_autocmd("ColorScheme", {
  desc = "Keep window backgrounds transparent",
  callback = make_transparent,
})
