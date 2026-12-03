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

vim.api.nvim_create_autocmd("BufReadCmd", {
  pattern = { "*.png", "*.jpg", "*.jpeg", "*.gif", "*.webp", "*.mp4", "*.mkv", "*.mov", "*.webm" },
  callback = function(args)
    local file = vim.api.nvim_buf_get_name(args.buf)
    local cmd
    if vim.fn.has("mac") == 1 then
      cmd = { "open", file }
    elseif vim.fn.has("win32") == 1 then
      cmd = { "cmd.exe", "/c", "start", "", file }
    else
      cmd = { "xdg-open", file }
    end

    vim.fn.jobstart(cmd, { detach = true })
    vim.schedule(function()
      if vim.api.nvim_buf_is_valid(args.buf) then
        vim.api.nvim_buf_delete(args.buf, { force = true })
      end
    end)
  end,
})
