return {
  -- Colorscheme
  {
    "catppuccin/nvim",
    name     = "catppuccin",
    lazy     = false,
    priority = 1000,
    config   = function()
      require("catppuccin").setup({ flavour = "mocha" })
      vim.cmd.colorscheme("catppuccin")
    end,
  },

  -- Statusline
  {
    "nvim-lualine/lualine.nvim",
    event  = "VeryLazy",
    config = function()
      require("lualine").setup({ theme = "catppuccin" })
    end,
  },

  -- Explorador de archivos
  {
    "nvim-neo-tree/neo-tree.nvim",
    branch       = "v3.x",
    dependencies = { "nvim-lua/plenary.nvim", "MunifTanjim/nui.nvim" },
    keys         = {
      { "<leader>e", "<cmd>Neotree toggle<cr>", desc = "Explorador de archivos" },
    },
    config = function()
      require("neo-tree").setup({
        window = {
          mappings = {
            ["<C-j>"] = "open",          -- NUEVO: Ctrl + j para abrir (Bypass total)
            ["<cr>"]  = "open",          -- Mapeo de Enter normal
            ["<2-LeftMouse>"] = "none",  -- Bloqueo de ratón
          }
        },
        filesystem = {
          window = {
            mappings = {
              ["<C-j>"] = "open",        -- Doble seguridad en archivos
              ["<cr>"]  = "open",
            }
          }
        }
      })
    end,
  },

  -- Telescope
  { "nvim-lua/plenary.nvim", lazy = true },
  {
    "nvim-telescope/telescope.nvim",
    cmd          = "Telescope",
    dependencies = {
      "nvim-lua/plenary.nvim",
      { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
    },
    keys = {
      { "<leader>ff", "<cmd>Telescope find_files<cr>",                desc = "Buscar archivo" },
      { "<leader>fr", "<cmd>Telescope oldfiles<cr>",                  desc = "Archivos recientes" },
      { "<leader>fb", "<cmd>Telescope buffers<cr>",                   desc = "Buffers abiertos" },
      { "<leader>fg", "<cmd>Telescope live_grep<cr>",                 desc = "Buscar texto" },
      { "<leader>fw", "<cmd>Telescope grep_string<cr>",               desc = "Buscar palabra" },
      { "<leader>fs", "<cmd>Telescope lsp_document_symbols<cr>",      desc = "Símbolos archivo" },
      { "<leader>fS", "<cmd>Telescope lsp_workspace_symbols<cr>",     desc = "Símbolos proyecto" },
      { "<leader>fd", "<cmd>Telescope diagnostics<cr>",               desc = "Errores" },
      { "<leader>fk", "<cmd>Telescope keymaps<cr>",                   desc = "Ver atajos" },
      { "<leader>/",  "<cmd>Telescope current_buffer_fuzzy_find<cr>", desc = "Buscar aquí" },
    },
    config = function()
      local telescope = require("telescope")
      local actions   = require("telescope.actions")
      telescope.setup({
        defaults = {
          file_ignore_patterns = { "target/", ".git/", "node_modules/" },
          mappings = {
            i = {
              ["<C-k>"] = actions.move_selection_previous,
              ["<C-j>"] = actions.move_selection_next,
              ["<C-q>"] = actions.send_selected_to_qflist + actions.open_qflist,
              ["<Esc>"] = actions.close,
            },
          },
          layout_config = { horizontal = { preview_width = 0.55 } },
        },
        pickers = { find_files = { hidden = true } },
      })
      pcall(telescope.load_extension, "fzf")
    end,
  },

  -- which-key
  {
    "folke/which-key.nvim",
    event  = "VeryLazy",
    config = function()
      local wk = require("which-key")
      wk.setup({ delay = 400, win = { border = "rounded" } })
      wk.add({
        { "<leader>f", group = "buscar"  },
        { "<leader>r", group = "rust"    },
        { "<leader>d", group = "debug"   },
        { "<leader>w", group = "guardar" },
        { "<leader>q", group = "salir"   },
        { "g",         group = "ir a…"   },
      })
    end,
  },
}