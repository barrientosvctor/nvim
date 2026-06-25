require("telescope").setup {
    defaults = {
        sorting_strategy = "ascending",
        layout_config = {
            horizontal = {
                prompt_position = "top",
            },
            height = 0.80,
        },
    },
    pickers = {
        find_files = {
            hidden = true
        },
    }
}

Map("n", "<Leader>ff", ":Telescope find_files<cr>", { desc = "Open files." })
Map("n", "<Leader>fb", ":Telescope buffers<cr>", { desc = "Lists active buffers." })
Map("n", "<Leader>fg", ":Telescope live_grep<cr>", { desc = "Grep in the workspace." })
Map("n", "<Leader>fh", ":Telescope help_tags<cr>", { desc = "Open help tags." })
