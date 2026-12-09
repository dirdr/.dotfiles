return {
  {
    "sanathks/workspace.nvim",
    dependencies = { "nvim-telescope/telescope.nvim" },
    config = function()
      -- opening workspace with keymap open the folder inside workspace
      -- selecting one create a new tmux session based on this folder
      -- only workspaces whose folder exists on this machine are registered
      local workspaces = vim.tbl_filter(function(ws)
        return vim.fn.isdirectory(vim.fn.expand(ws.path)) == 1
      end, {
        { name = "NUMSPOT", path = "~/dev/sources_numspot/", keymap = { "<leader>tpn" } },
        { name = "PERS", path = "~/dev/sources_pers", keymap = { "<leader>tpp" } },
      })
      if #workspaces == 0 then
        return -- e.g. a machine without these folders
      end
      require("workspace").setup({ workspaces = workspaces })
      local workspace = require("workspace")
      -- set keymap to see current tmux session for the workspace
      vim.keymap.set("n", "<leader>ts", workspace.tmux_sessions)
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
