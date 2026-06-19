require("nvim-treesitter").setup {
    highlight = { enable = true },
    indent = { enable = true },
}

require("nvim-treesitter").install { "markdown", "vimdoc" }
