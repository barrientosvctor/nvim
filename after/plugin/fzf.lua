require("fzf-lua").setup {
    "max-perf",
    winopts = {
        preview = {
            default = "builtin"
        }
    },
}

Map("n", "<Leader>ff", ":FzfLua files<cr>", { desc = "Open files." })
Map("n", "<Leader>fb", ":FzfLua buffers<cr>", { desc = "Lists active buffers." })
Map("n", "<Leader>fg", ":FzfLua live_grep<cr>", { desc = "Grep in the workspace." })
Map("n", "<Leader>fd", function()
    return require("fzf-lua").files { cwd = vim.fn.stdpath "config" }
end, { desc = "Open Nvim dotfiles." })
