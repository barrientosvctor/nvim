local function my_on_attach(bufnr)
    local api = require("nvim-tree.api")

    local function opts(desc)
        return { desc = "nvim-tree: " .. desc, buffer = bufnr, noremap = true, silent = true, nowait = true }
    end

    -- Load the default nvim-tree mappings first
    api.config.mappings.default_on_attach(bufnr)

    -- Custom keymaps
    vim.keymap.set("n", "h", api.node.open.edit, opts("Open file or folder"))
end

return {
    "nvim-tree/nvim-tree.lua",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    version = "*",
    cmd = { "NvimTreeToggle", "NvimTreeRefresh", "NvimTreeOpen", "NvimTreeClose" },
    keys = {
        {
            "<Leader>fe",
            function()
                require("nvim-tree.api").tree.toggle({ find_file = true, update_root = true })
            end,
            mode = "n",
            desc = "Open NvimTree."
        },
    },
    opts = {
	on_attach = my_on_attach,
        disable_netrw = true,
        hijack_netrw  = true,
        view          = {
            width = 30,
            side = "right",
            preserve_window_proportions = true,
        },
        renderer      = {
            add_trailing = true,
            group_empty = true,
            indent_markers = {
                enable = true,
                inline_arrows = true,
            },
        },
        git           = {
            enable = vim.fn.executable "git" == 1,
        },
        filters       = {
            dotfiles = true,
            git_ignored = true,
        },
        actions       = {
            open_file = {
                quit_on_open = true,
            },
        },
    },
}
