return {
  {
    "sanathks/workspace.nvim",
    dependencies = { "nvim-telescope/telescope.nvim" },
    config = function()
      -- opening workspace with keymap open the folder inside workspace
      -- selecting one create a new tmux session based on this folder
      local workspace = require("workspace")
      -- tmux session picker works without any workspace
      vim.keymap.set("n", "<leader>ts", workspace.tmux_sessions)
      -- workspaces differ per machine: they live in the untracked lua/config/local.lua
      --   return { workspaces = { { name = "DEV", path = "~/dev", keymap = { "<leader>tpd" } } } }
      local local_file = vim.fn.stdpath("config") .. "/lua/config/local.lua"
      if not vim.uv.fs_stat(local_file) then
        return
      end
      local workspaces = require("config.local").workspaces or {}
      if #workspaces > 0 then
        workspace.setup({ workspaces = workspaces })
      end
    end,
  },
  {
    "christoomey/vim-tmux-navigator",
    cmd = {
      "TmuxNavigateLeft",
      "TmuxNavigateDown",
      "TmuxNavigateUp",
      "TmuxNavigateRight",
      "TmuxNavigatePrevious",
    },
    keys = {
      { "<c-h>", "<cmd><C-U>TmuxNavigateLeft<cr>" },
      { "<c-j>", "<cmd><C-U>TmuxNavigateDown<cr>" },
      { "<c-k>", "<cmd><C-U>TmuxNavigateUp<cr>" },
      { "<c-l>", "<cmd><C-U>TmuxNavigateRight<cr>" },
      { "<c-\\>", "<cmd><C-U>TmuxNavigatePrevious<cr>" },
    },
  },
}
