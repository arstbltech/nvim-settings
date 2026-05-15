return {

  -- Cliente DAP
  {
    "mfussenegger/nvim-dap",
    dependencies = {
      -- UI visual: paneles de variables, stack, breakpoints
      {
        "rcarriga/nvim-dap-ui",
        dependencies = { "nvim-neotest/nvim-nio" },
        config = function()
          local dap, dapui = require("dap"), require("dapui")

          dapui.setup({
            layouts = {
              {
                -- Panel izquierdo: variables y watches
                elements = {
                  { id = "scopes",      size = 0.40 },
                  { id = "breakpoints", size = 0.20 },
                  { id = "stacks",      size = 0.25 },
                  { id = "watches",     size = 0.15 },
                },
                size = 40,
                position = "left",
              },
              {
                -- Panel inferior: consola y repl
                elements = {
                  { id = "repl",    size = 0.5 },
                  { id = "console", size = 0.5 },
                },
                size = 10,
                position = "bottom",
              },
            },
          })

          -- Abre/cierra la UI automáticamente al iniciar/terminar debug
          dap.listeners.after.event_initialized["dapui_config"]  = function() dapui.open() end
          dap.listeners.before.event_terminated["dapui_config"]  = function() dapui.close() end
          dap.listeners.before.event_exited["dapui_config"]      = function() dapui.close() end
        end,
      },

      -- codelldb via mason
      {
        "jay-babu/mason-nvim-dap.nvim",
        dependencies = { "williamboman/mason.nvim" },
        config = function()
          require("mason-nvim-dap").setup({
            ensure_installed  = { "codelldb" },
            automatic_install = true,
            handlers = {},
          })
        end,
      },
    },

    config = function()
      local dap = require("dap")

      -- Icono de breakpoint en el gutter
      vim.fn.sign_define("DapBreakpoint", {
        text = "●", texthl = "DiagnosticError", linehl = "", numhl = ""
      })
      vim.fn.sign_define("DapBreakpointHit", {
        text = "▶", texthl = "DiagnosticOk", linehl = "Visual", numhl = ""
      })

      -- Adaptador codelldb (mason lo instala aquí)
      local mason_path = vim.fn.stdpath("data") .. "/mason/packages/codelldb"
      local codelldb_path = mason_path .. "/extension/adapter/codelldb"
      local liblldb_path  = mason_path .. "/extension/lldb/lib/liblldb"

      -- En macOS la extensión es .dylib, en Linux es .so
      local liblldb_ext = vim.fn.has("mac") == 1 and ".dylib" or ".so"
      liblldb_path = liblldb_path .. liblldb_ext

      dap.adapters.codelldb = {
        type    = "server",
        port    = "${port}",
        executable = {
          command = codelldb_path,
          args    = { "--liblldb", liblldb_path, "--port", "${port}" },
        },
      }

      -- Configuración para Rust
      dap.configurations.rust = {
        {
          name    = "Debug ejecutable",
          type    = "codelldb",
          request = "launch",
          -- cargo build y apunta al binario resultante
          program = function()
            vim.fn.system("cargo build 2>/dev/null")
            local crate = vim.fn.trim(vim.fn.system("cargo metadata --no-deps --format-version 1 | python3 -c \"import sys,json; print(json.load(sys.stdin)['packages'][0]['name'])\""))
            return "target/debug/" .. crate
          end,
          cwd            = "${workspaceFolder}",
          stopOnEntry    = false,
          args           = {},
        },
        {
          name    = "Debug con argumentos",
          type    = "codelldb",
          request = "launch",
          program = function()
            vim.fn.system("cargo build 2>/dev/null")
            local crate = vim.fn.trim(vim.fn.system("cargo metadata --no-deps --format-version 1 | python3 -c \"import sys,json; print(json.load(sys.stdin)['packages'][0]['name'])\""))
            return "target/debug/" .. crate
          end,
          cwd            = "${workspaceFolder}",
          stopOnEntry    = false,
          -- Te pide los args en una ventana emergente
          args = function()
            local input = vim.fn.input("Argumentos: ")
            return vim.split(input, " ")
          end,
        },
      }

      -- Keymaps del debugger
      local map = vim.keymap.set

      map("n", "<leader>db", dap.toggle_breakpoint,  { desc = "Toggle breakpoint" })
      map("n", "<leader>dB", function()
        dap.set_breakpoint(vim.fn.input("Condición: "))
      end,                                            { desc = "Breakpoint condicional" })
      map("n", "<leader>dc", dap.continue,           { desc = "Continuar / iniciar" })
      map("n", "<leader>dn", dap.step_over,          { desc = "Step over (siguiente línea)" })
      map("n", "<leader>di", dap.step_into,          { desc = "Step into (entrar función)" })
      map("n", "<leader>do", dap.step_out,           { desc = "Step out (salir función)" })
      map("n", "<leader>dq", dap.terminate,          { desc = "Terminar debug" })
      map("n", "<leader>dr", dap.repl.open,          { desc = "Abrir REPL" })
      map("n", "<leader>du", function()
        require("dapui").toggle()
      end,                                            { desc = "Toggle UI debug" })
    end,
  },
}