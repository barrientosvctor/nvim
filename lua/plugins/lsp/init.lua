return {
    "mason-org/mason-lspconfig.nvim",
    opts = {},
    dependencies = {
        { "mason-org/mason.nvim", opts = {} },
        "neovim/nvim-lspconfig",
        {
            "ray-x/lsp_signature.nvim",
            event = "InsertEnter",
            opts = {
                bind = true,
                handler_opts = {
                    border = "rounded"
                }
            },
        }
    },
}
