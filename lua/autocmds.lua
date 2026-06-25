local create_cmd = vim.api.nvim_create_user_command

create_cmd("ToggleBackground", function()
    if vim.o.background == "dark" then
        vim.o.background = "light"
    else
        vim.o.background = "dark"
    end
end, {})

create_cmd("PackRemove", function()
    local inactive_plugins = vim.iter(vim.pack.get())
     :filter(function(x) return not x.active end)
     :map(function(x) return x.spec.name end)
     :totable()

     vim.pack.del(inactive_plugins)
end, {})
