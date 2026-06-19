Map = vim.keymap.set

Map("n", "<ESC>", "<Cmd>nohlsearch<CR>", { desc = "Clear search highlights on pressing <Esc> in normal mode" })

-- Open terminal
Map("n", "<Leader>th", function()
    vim.cmd.new()
    vim.cmd.wincmd "J"
    vim.api.nvim_win_set_height(0, 12)
    vim.wo.winfixheight = true
    vim.cmd.term()
end, { desc = "Opens a horizontal terminal." })
Map("n", "<Leader>tv", function()
    vim.cmd.new()
    vim.cmd.wincmd "L"
    vim.api.nvim_win_set_width(0, 60)
    vim.wo.winfixwidth = true
    vim.cmd.term()
end, { desc = "Opens a vertical terminal." })

-- Tabs
Map("n", "<Leader>te", "<Cmd>tabedit<CR>", { desc = "Opens a new tab." })
Map("n", "<Leader>tp", "<Cmd>tabprevious<CR>", { desc = "Go to the previous tab." })
Map("n", "<Leader>tn", "<Cmd>tabnext<CR>", { desc = "Go to the next tab." })

-- Terminal
Map("t", "<Esc><Esc>", "<C-\\><C-n>")
Map("t", "<C-h>", "<C-\\><C-n><C-w>h")
Map("t", "<C-j>", "<C-\\><C-n><C-w>j")
Map("t", "<C-k>", "<C-\\><C-n><C-w>k")
Map("t", "<C-l>", "<C-\\><C-n><C-w>l")

vim.api.nvim_create_user_command("ToggleBackground", function()
    if vim.o.background == "dark" then
        vim.o.background = "light"
    else
        vim.o.background = "dark"
    end
end, {})
