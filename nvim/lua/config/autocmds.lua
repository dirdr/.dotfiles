-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
-- Add any additional autocmds herevim.keymap.set("n", "d", '"_d', { noremap = true, silent = true })
vim.api.nvim_create_autocmd("BufEnter", {
  group = vim.api.nvim_create_augroup("FormatOptions", {}),
  pattern = "*",
  callback = function()
    vim.opt.formatoptions:remove({ "r", "o" })
  end,
})

-- No LSP semantic tokens: keeps variables in the plain foreground color
vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(ev)
    local client = vim.lsp.get_client_by_id(ev.data.client_id)
    if client then
      client.server_capabilities.semanticTokensProvider = nil
    end
  end,
})

-- Neovim enables LSP color swatches by default: keep color codes as plain text
vim.lsp.document_color.enable(false)

vim.api.nvim_create_autocmd("FileType", {
  pattern = "go",
  callback = function()
    vim.opt_local.expandtab = false
    vim.opt_local.tabstop = 4
    vim.opt_local.shiftwidth = 4
    vim.opt_local.listchars = { tab = "  ", trail = "•", nbsp = "¬" }
  end,
})

local ts_highlight_fts = { "helm", "terraform", "hcl", "yaml", "gomod", "gosum" }

vim.api.nvim_create_autocmd("FileType", {
  pattern = ts_highlight_fts,
  callback = function(ev)
    pcall(vim.treesitter.start, ev.buf)
  end,
})
