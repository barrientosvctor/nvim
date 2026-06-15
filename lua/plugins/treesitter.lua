return {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    event = { "BufReadPost", "BufEnter" },
    cmd = { "TSInstall", "TSpdate" },
    main = "nvim-treesitter",
    opts = {
        ensure_installed = { "markdown", "vimdoc" },
        auto_install = false,
        highlight = { enable = true },
        indent = { enable = true },
    },
    config = function(_, opts)
      local treesitter = require "nvim-treesitter"
      treesitter.setup(opts)
    end,
}
