require("mason").setup()
require("mason-lspconfig").setup()

require("lsp_signature").setup {
    bind = true,
    handler_opts = {
        border = "rounded"
    }
}

local capabilities = vim.lsp.protocol.make_client_capabilities()
capabilities = vim.tbl_deep_extend("force", capabilities, require("cmp_nvim_lsp").default_capabilities())

vim.lsp.config("*", { capabilities = capabilities })
vim.diagnostic.config({ virtual_text = true })

vim.api.nvim_create_autocmd("LspAttach", {
    group = vim.api.nvim_create_augroup("ModLspConfig", {}),
    callback = function(ev)
        vim.bo[ev.buf].omnifunc = "v:lua.vim.lsp.omnifunc"
        local opts = { buffer = ev.buf }

        vim.keymap.set("n", "<Leader>rn", vim.lsp.buf.rename, opts)
        vim.keymap.set("n", "<Leader>ca", vim.lsp.buf.code_action, opts)
        vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
        vim.keymap.set("i", "<C-s>", vim.lsp.buf.signature_help, opts)
        vim.keymap.set("n", "<Leader>dn", function()
            vim.diagnostic.jump({
                count = 1,
                on_jump = function()
                    vim.diagnostic.open_float()
                end
            })
        end, opts)
        vim.keymap.set("n", "<Leader>dp", function()
            vim.diagnostic.setloclist({ open = true })
        end, opts)
        vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
        vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)
        vim.keymap.set("n", "gI", vim.lsp.buf.implementation, opts)
        vim.keymap.set("n", "<Leader>D", vim.lsp.buf.type_definition, opts)
        vim.keymap.set("n", "gD", vim.lsp.buf.declaration, opts)

        vim.api.nvim_buf_create_user_command(ev.buf, "Format", function()
            return vim.lsp.buf.format()
        end, { desc = "Auto format the actual buffer." })
    end
})

-- CUSTOM SETTINGS FOR INDIVIDUAL LSP
vim.lsp.config("lua_ls", {
    settings = {
        Lua = {
            diagnostics = { globals = { "vim" } }
        }
    }
})
