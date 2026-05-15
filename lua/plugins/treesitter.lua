return {
    {
        "nvim-treesitter/nvim-treesitter",
        build = ":TSUpdate",
        opts = {
            ensure_installed = { "rust", "lua", "vim", "vimdoc" },
            auto_install = true,
            highlight = {
                enable = true,
            },
        },
    }
}