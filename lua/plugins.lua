local gh = function(x) return "https://github.com/" .. x end

vim.pack.add({
    { src = gh("nvim-treesitter/nvim-treesitter") },

    { src = gh("nvim-tree/nvim-web-devicons") },
    { src = gh("nvim-lualine/lualine.nvim") },
    { src = gh("nvim-tree/nvim-tree.lua") },
    { src = gh("nvim-telescope/telescope.nvim") },
    { src = gh("nvim-lua/plenary.nvim") },

    { src = gh("neovim/nvim-lspconfig") },
    { src = gh("mason-org/mason.nvim") },
    { src = gh("mason-org/mason-lspconfig.nvim") },
    { src = gh("ray-x/lsp_signature.nvim") },

    { src = gh("hrsh7th/nvim-cmp") },
    { src = gh("L3MON4D3/LuaSnip") },
    { src = gh("rafamadriz/friendly-snippets") },
    { src = gh("hrsh7th/cmp-nvim-lsp") },
    { src = gh("saadparwaiz1/cmp_luasnip") },
    { src = gh("windwp/nvim-autopairs") },

    { src = gh("mfussenegger/nvim-dap") },
    { src = gh("nvim-neotest/nvim-nio") },
    { src = gh("rcarriga/nvim-dap-ui") },
    { src = gh("theHamsta/nvim-dap-virtual-text") },

    { src = gh("folke/which-key.nvim") },

    { src = gh("tpope/vim-fugitive") },
})
