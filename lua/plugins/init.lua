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
--rust
vim.g.rustaceanvim = {
  server = {
    on_attach = function(client, bufnr)
      -- Esto activa los Inlay Hints automáticamente al entrar a un archivo .rs
      if vim.lsp.inlay_hint then
        vim.lsp.inlay_hint.enable(true, { bufnr = bufnr })
      end
    end,
    settings = {
      ['rust-analyzer'] = {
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
  { import = "plugins.ui"  },
  { import = "plugins.lsp" },
  { import = "plugins.completion" },
  { import = "plugins.treesitter" },
  { import = "plugins.debug"      },
  {
    'mrcjkb/rustaceanvim',
    version = '^5', -- Recomendado para Neovim estable
    lazy = false,    -- Es importante que NO sea lazy para que cargue con archivos .rs
  },
  

}, {
  -- Opciones de lazy.nvim
  checker = { enabled = true },   -- avisa si hay updates disponibles
  change_detection = { notify = false }, -- no molesta si editas configs
  ui = { border = "rounded" },
})

