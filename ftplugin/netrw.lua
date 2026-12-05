vim.keymap.set("n", "h", "<Plug>NetrwLocalBrowseCheck", {
    buffer = true,
    remap = true,
    silent = true,
    desc = "Netrw: Open file or directory",
})

vim.keymap.set("n", "qq", ":bd<cr>", {
    buffer = true,
    desc = "Netrw: Close netrw window.",
})
