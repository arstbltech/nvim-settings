-- 1. Ruta donde vivirá lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

-- 2. Si no existe, lo clona de GitHub automáticamente
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git", "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",
    lazypath,
  })
end

-- 3. Lo agrega al runtimepath de Neovim
vim.opt.rtp:prepend(lazypath)

-- Guardar automáticamente al salir de modo inserción o al modificar texto
vim.api.nvim_create_autocmd({ "InsertLeave", "TextChanged" }, {
  pattern = "*",
  callback = function()
    if vim.bo.modified and vim.fn.empty(vim.fn.expand("%:t")) == 0 then
      vim.cmd("silent! write")
    end
  end,
})

-- Configuración de Rust (rustaceanvim)
-- Se mantiene aquí global porque el plugin lee esta variable antes de cargar el servidor
vim.g.rustaceanvim = {
  server = {
    on_attach = function(client, bufnr)
      if vim.lsp.inlay_hint then
        vim.lsp.inlay_hint.enable(true, { bufnr = bufnr })
      end
    end,
    settings = {
      ["rust-analyzer"] = {
        checkOnSave = {
          command = "clippy",
        },
        diagnostics = {
          enable = true,
        },
        inlayHints = {
          typeHints = { enable = true },
          parameterHints = { enable = true },
          chainingHints = { enable = true },
        },
      },
    },
  },
}

-- 4. Inicializa lazy con tu lista de plugins
require("lazy").setup({
  { import = "plugins.ui"         },
  { import = "plugins.lsp"        }, -- <- Aquí es donde debe vivir clangd ahora
  { import = "plugins.completion" },
  { import = "plugins.treesitter" },
  { import = "plugins.debug"      },
  {
    "mrcjkb/rustaceanvim",
    version = "^5",
    lazy = false,
  },
}, {
  checker = { enabled = true },
  change_detection = { notify = false },
  ui = { border = "rounded" },
})