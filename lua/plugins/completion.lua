return {
  -- Motor de autocompletado
  {
    "hrsh7th/nvim-cmp",
    event = "InsertEnter",
    dependencies = {
      "hrsh7th/cmp-nvim-lsp",     -- fuente: LSP
      "hrsh7th/cmp-buffer",       -- fuente: texto del buffer
      "hrsh7th/cmp-path",         -- fuente: rutas del sistema
      "L3MON4D3/LuaSnip",         -- motor de snippets
      "saadparwaiz1/cmp_luasnip", -- fuente: snippets
    },
    config = function()
      local cmp = require("cmp")
      local luasnip = require("luasnip")

      cmp.setup({
        snippet = {
          expand = function(args)
            luasnip.lsp_expand(args.body)
          end,
        },

        -- Configuración de Mapeos
        mapping = cmp.mapping.preset.insert({
          ["<C-Space>"] = cmp.mapping.complete(), -- Abre el menú manualmente

          -- EL FIX: Enter inteligente
          ["<CR>"] = cmp.mapping({
            i = function(fallback)
              if cmp.visible() and cmp.get_active_entry() then
                -- Si el menú está abierto y hay algo seleccionado, confirma
                cmp.confirm({ select = false })
              else
                -- Si no, deja que la tecla "caiga" al siguiente plugin (Neo-tree)
                fallback()
              end
            end,
            s = cmp.mapping.confirm({ select = true }),
            c = cmp.mapping.confirm({ select = false }),
          }),

          -- Tab para navegar o saltar en snippets
          ["<Tab>"] = cmp.mapping(function(fallback)
            if cmp.visible() then
              cmp.select_next_item()
            elseif luasnip.expand_or_jumpable() then
              luasnip.expand_or_jump()
            else
              fallback()
            end
          end, { "i", "s" }),

          ["<S-Tab>"] = cmp.mapping(function(fallback)
            if cmp.visible() then
              cmp.select_prev_item()
            elseif luasnip.jumpable(-1) then
              luasnip.jump(-1)
            else
              fallback()
            end
          end, { "i", "s" }),
        }),

        -- Fuentes de datos
        sources = cmp.config.sources({
          { name = "nvim_lsp" }, -- Prioridad: LSP (Rust/Go)
          { name = "luasnip" },  -- Snippets
          { name = "buffer" },   -- Palabras en el archivo actual
          { name = "path" },     -- Rutas de carpetas
        }),

        -- Estética: Bordes redondeados
        window = {
          completion = cmp.config.window.bordered(),
          documentation = cmp.config.window.bordered(),
        },
      })
    end,
  },
}