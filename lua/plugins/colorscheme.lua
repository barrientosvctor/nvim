return {
    {
        "barrientosvctor/abyss.nvim",
        enabled = true,
        dev = true,
        priority = 1000,
        opts = {},
        config = function(_, opts)
            require "abyss".setup(opts)
            vim.cmd.colorscheme "abyss"
        end
    }
}
