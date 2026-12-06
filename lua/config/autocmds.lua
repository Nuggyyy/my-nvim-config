-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")
vim.api.nvim_create_autocmd("ColorScheme", {
  callback = function()
    local groups = vim.fn.getcompletion("@keyword", "highlight")
    vim.list_extend(groups, {
      "Keyword",
      "Conditional",
      "Repeat",
      "@variable.builtin", -- self, cls, this, etc.
    })
    for _, group in ipairs(groups) do
      local hl = vim.api.nvim_get_hl(0, { name = group, link = false })
      hl.italic = false
      vim.api.nvim_set_hl(0, group, hl)
    end
  end,
})

vim.api.nvim_create_autocmd("ColorScheme", {
  callback = function()
    -- take the colour from the theme's comment group
    -- (or replace with a hex string, e.g. fg = "#8a9bb5")
    local comment = vim.api.nvim_get_hl(0, { name = "Comment", link = false })

    for _, group in ipairs({ "@string.documentation", "@string.documentation.python" }) do
      vim.api.nvim_set_hl(0, group, { fg = "#8cc751", italic = true })
    end
  end,
})
