return {
  {
    "mrcjkb/rustaceanvim",
    opts = {
      server = {
        on_attach = function(_, bufnr)
          vim.keymap.set("n", "<leader>cR", function()
            vim.cmd.RustLsp("codeAction")
          end, { desc = "Code Action", buffer = bufnr })
          vim.keymap.set("n", "<leader>dr", function()
            vim.cmd.RustLsp("debuggables")
          end, { desc = "Rust Debuggables", buffer = bufnr })
          vim.keymap.set("n", "<leader>cD", function()
            vim.cmd.RustLsp({ "renderDiagnostic", "current" })
          end, { desc = "Rust Render Diagnostic", buffer = bufnr })
          vim.keymap.set("n", "<leader>cE", function()
            vim.cmd.RustLsp({ "explainError", "current" })
          end, { desc = "Rust Explain Error", buffer = bufnr })
        end,
      },
    },
  },
}
