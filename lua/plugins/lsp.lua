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
        ensure_installed = { "clangd" },
        automatic_installation = true,
      })
    end,
  },

  -- 3. nvim-lspconfig: configuración con la API moderna (Neovim 0.11+)
  {
    "neovim/nvim-lspconfig",
    dependencies = { "williamboman/mason-lspconfig.nvim" },
    config = function()
      -- Capturamos las capacidades para el autocompletado
      local capabilities = require("cmp_nvim_lsp").default_capabilities()

      -- Autocmd moderno para keymaps comunes a todos los LSPs (LspAttach)
      vim.api.nvim_create_autocmd("LspAttach", {
        callback = function(args)
          local client = vim.lsp.get_client_by_id(args.data.client_id)
          local map = function(keys, func, desc)
            vim.keymap.set("n", keys, func, { buffer = args.buf, desc = desc })
          end

          -- Tus mapas globales de LSP
          map("<leader>r",  vim.lsp.buf.format,      "Formatear código")
          map("gd",         vim.lsp.buf.definition,  "Ir a definición")
          map("K",          vim.lsp.buf.hover,       "Documentación")
          map("<leader>rn", vim.lsp.buf.rename,      "Renombrar símbolo")
          map("<leader>ca", vim.lsp.buf.code_action, "Code actions")
          map("gr",         vim.lsp.buf.references,  "Ver referencias")

          -- Activar Inlay Hints de forma nativa
          if client and vim.lsp.inlay_hint then
            vim.lsp.inlay_hint.enable(true, { bufnr = args.buf })
          end

          -- Atajo exclusivo de C++ para alternar entre Header y Source
          if client and client.name == "clangd" then
            map("<leader>ch", "<cmd>ClangdSwitchSourceHeader<cr>", "Alternar Header/Source")
          end
        end,
      })

      -- =============================================================
      -- NUEVA API: Configuración moderna de clangd sin require('lspconfig')
      -- =============================================================
      vim.lsp.config("clangd", {
        cmd = { "clangd", "--background-index", "--clang-tidy" },
        capabilities = capabilities,
        settings = {
          clangd = {
            InlayHints = {
              Enabled = true,
              DeducedTypes = true,
              ParameterNames = true,
            },
            fallbackFlags = { "-std=c++20" },
          },
        },
      })

      -- Activar el servidor de forma explícita bajo el nuevo esquema
      vim.lsp.enable("clangd")

    end,
  },
}