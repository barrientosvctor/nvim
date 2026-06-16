return {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    event = { "BufReadPost", "BufEnter" },
    cmd = { "TSInstall", "TSpdate" },
    main = "nvim-treesitter",
    opts = {
        highlight = { enable = true },
        indent = { enable = true },
    },
    config = function(_, opts)
      local treesitter = require "nvim-treesitter"
      treesitter.setup(opts)
      treesitter.install({ "vimdoc", "markdown" })
    end,
}
