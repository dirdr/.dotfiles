-- Kubernetes CRD support for yamlls (diogo464/kubernetes.nvim)
local kubernetes_schema = vim.fs.joinpath(vim.fn.stdpath("data"), "kubernetes.nvim", "schema.json")

return {
  {
    "diogo464/kubernetes.nvim",
    opts = {
      schema_strict = true,
      schema_generate_always = false,
      patch = true,
    },
  },
  {
    "neovim/nvim-lspconfig",
    dependencies = { "diogo464/kubernetes.nvim" },
    opts = {
      servers = {
        yamlls = {
          settings = {
            yaml = {
              schemas = {
                [kubernetes_schema] = "*.yaml",
              },
            },
          },
        },
      },
    },
  },
}
