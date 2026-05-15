return {

  -- 1. Mason: instala y gestiona servidores LSP, linters, formatters
  {
    "williamboman/mason.nvim",
    build = ":MasonUpdate",
    config = function()
      require("mason").setup({
        ui = { border = "rounded" },
      })
    end,
  },

  -- 2. Puente entre mason y lspconfig (sincroniza instalaciones)
  {
    "williamboman/mason-lspconfig.nvim",
    dependencies = { "williamboman/mason.nvim" },
    config = function()
      require("mason-lspconfig").setup({
        automatic_installation = true,
      })
    end,
  },

-- nvim-lspconfig: configuración moderna
{
  "neovim/nvim-lspconfig",
  dependencies = { "williamboman/mason-lspconfig.nvim" },
  config = function()
    -- En lugar de un 'require' global, configuramos directamente
    local capabilities = require("cmp_nvim_lsp").default_capabilities()

    -- Autocmd para keymaps (este bloque está bien estructurado)
    vim.api.nvim_create_autocmd("LspAttach", {
      callback = function(args)
        local map = function(keys, func, desc)
          vim.keymap.set("n", keys, func, { buffer = args.buf, desc = desc })
        end
        map("<leader>r", vim.lsp.buf.format, "Formatear código")
        map("gd",         vim.lsp.buf.definition,      "Ir a definición")
        map("K",          vim.lsp.buf.hover,           "Documentación")
        map("<leader>rn", vim.lsp.buf.rename,          "Renombrar símbolo")
        map("<leader>ca", vim.lsp.buf.code_action,     "Code actions")
        -- ... tus otros mapas
      end,
    })

  end,
},
vim.lsp.inlay_hint.enable(false)

}