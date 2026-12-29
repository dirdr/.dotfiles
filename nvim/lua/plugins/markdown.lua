return {
  {
    "iamcco/markdown-preview.nvim",
    init = function()
      -- Keep one browser preview that follows the current markdown buffer, to read OpenSpec changes file after file.
      vim.g.mkdp_combine_preview = 1
      vim.g.mkdp_combine_preview_auto_refresh = 1
      vim.g.mkdp_auto_close = 0
    end,
  },
}
