return {
  {
    "stevearc/oil.nvim",
    lazy = false, -- must load at startup to take over `nvim <dir>` / `:e <dir>`
    opts = {
      default_file_explorer = true,
      view_options = { show_hidden = true },
    },
    keys = {
      { "-", "<cmd>Oil<cr>", desc = "Open parent directory (Oil)" },
    },
  },
  -- Let Oil, not Snacks explorer, handle directory buffers
  {
    "folke/snacks.nvim",
    opts = { explorer = { replace_netrw = false } },
  },
}
