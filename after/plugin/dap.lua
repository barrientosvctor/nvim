local dap, dapui = require "dap", require "dapui"

dapui.setup()
require("nvim-dap-virtual-text").setup { commented = true }

dap.listeners.before.attach.dapui_config = function()
    dapui.open()
end
dap.listeners.before.launch.dapui_config = function()
    dapui.open()
end
dap.listeners.before.event_terminated.dapui_config = function()
    dapui.close()
end
dap.listeners.before.event_exited.dapui_config = function()
    dapui.close()
end

if vim.fn.exepath "gdb" ~= "" then
    dap.adapters.gdb = {
        type = "executable",
        command = "gdb",
        args = { "--interpreter=dap", "--eval-command", "set print pretty on" }
    }

    dap.configurations.c = {
        {
            name = "Launch",
            type = "gdb",
            request = "launch",
            program = function()
                return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/", "file")
            end,
            args = {}, -- provide arguments if needed
            cwd = "${workspaceFolder}",
            stopAtBeginningOfMainSubprogram = false,
        },
        {
            name = "Select and attach to process",
            type = "gdb",
            request = "attach",
            program = function()
                return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/", "file")
            end,
            pid = function()
                local name = vim.fn.input("Executable name (filter): ")
                return require("dap.utils").pick_process({ filter = name })
            end,
            cwd = "${workspaceFolder}"
        },
        {
            name = "Attach to gdbserver :1234",
            type = "gdb",
            request = "attach",
            target = "localhost:1234",
            program = function()
                return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/", "file")
            end,
            cwd = "${workspaceFolder}"
        }
    }

    dap.configurations.cpp = dap.configurations.c
    dap.configurations.rust = dap.configurations.c
end

Map("n", "<F5>", dap.continue)
Map("n", "<F6>", dap.step_into)
Map("n", "<F7>", dap.step_over)
Map("n", "<F8>", dap.restart)
Map("n", "<Leader>tb", dap.toggle_breakpoint)
Map("n", "<Leader>?", function()
    dapui.eval(nil, { enter = true })
end)
