return {
    "mfussenegger/nvim-dap",
    dependencies = {
        {
            "rcarriga/nvim-dap-ui",
            dependencies = { "nvim-neotest/nvim-nio" },
            opts = {},
        },
        {
            "theHamsta/nvim-dap-virtual-text",
            opts = {},
        },
        {
            "mfussenegger/nvim-dap-python",
            lazy = true, -- load only with nvim-dap, not on its own
            config = function()
                local py = require("dap-python")
                local setup = function()
                    py.setup(vim.fn.stdpath("data") .. "/mason/packages/debugpy/venv/bin/python")
                end
                vim.api.nvim_create_autocmd("FileType", {
                    pattern = "python",
                    callback = setup,
                })
                -- plugin may load after the FileType event already fired
                if vim.bo.filetype == "python" then
                    setup()
                end
            end,
        },
        {
            "jay-babu/mason-nvim-dap.nvim",
            dependencies = { "williamboman/mason.nvim" },
            opts = {
                ensure_installed = {
                    "python",
                    "bash",
                },
                automatic_installation = true,
            },
        },
    },
    keys = {
        {
            "<leader>db",
            function()
                require("dap").toggle_breakpoint()
            end,
            desc = "Debug Breakpoint",
        },
        {
            "<leader>dc",
            function()
                require("dap").continue()
            end,
            desc = "Debug Continue",
        },
        {
            "<leader>di",
            function()
                require("dap").step_into()
            end,
            desc = "Debug Step Into",
        },
        {
            "<leader>dO",
            function()
                require("dap").step_over()
            end,
            desc = "Debug Step Over",
        },
        {
            "<leader>do",
            function()
                require("dap").step_out()
            end,
            desc = "Debug Step Out",
        },
        {
            "<leader>dt",
            function()
                require("dap").terminate()
            end,
            desc = "Debug Terminate",
        },
        {
            "<leader>du",
            function()
                require("dapui").toggle()
            end,
            desc = "Debug UI (toggle)",
        },
        {
            "<leader>de",
            function()
                require("dapui").eval(nil, { enter = true })
            end,
            mode = { "n", "v" },
            desc = "Debug Eval",
        },
        {
            "<leader>dj",
            function()
                require("dap").down()
            end,
            desc = "Debug Frame Down",
        },
        {
            "<leader>dk",
            function()
                require("dap").up()
            end,
            desc = "Debug Frame Up",
        },
        {
            "<leader>dB",
            function()
                require("dap").set_breakpoint(vim.fn.input("Breakpoint condition: "))
            end,
            desc = "Debug Breakpoint Condition",
        },
        {
            "<leader>dC",
            function()
                require("dap").run_to_cursor()
            end,
            desc = "Debug Run to Cursor",
        },
        {
            "<leader>dl",
            function()
                require("dap").run_last()
            end,
            desc = "Debug Run Last",
        },
        {
            "<leader>dP",
            function()
                require("dap").pause()
            end,
            desc = "Debug Pause",
        },
    },
    config = function()
        local dap = require("dap")
        local dapui = require("dapui")

        -- LazyVim-style: obvious stopped line + nicer breakpoint icons
        vim.api.nvim_set_hl(0, "DapStoppedLine", { default = true, link = "Visual" })

        local icons = {
            Stopped = { "󰁕 ", "DiagnosticWarn", "DapStoppedLine" },
            Breakpoint = " ",
            BreakpointCondition = " ",
            BreakpointRejected = { " ", "DiagnosticError" },
            LogPoint = ".>",
        }
        for name, sign in pairs(icons) do
            sign = type(sign) == "table" and sign or { sign }
            vim.fn.sign_define("Dap" .. name, {
                text = sign[1],
                texthl = sign[2] or "DiagnosticInfo",
                linehl = sign[3],
                numhl = sign[3],
            })
        end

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

        dap.adapters.bashdb = {
            type = "executable",
            command = vim.fn.stdpath("data") .. "/mason/packages/bash-debug-adapter/bash-debug-adapter",
            name = "bashdb",
        }

        dap.configurations.sh = {
            {
                type = "bashdb",
                request = "launch",
                name = "Launch file",
                showDebugOutput = true,
                pathBashdb = vim.fn.stdpath("data") .. "/mason/packages/bash-debug-adapter/extension/bashdb_dir/bashdb",
                pathBashdbLib = vim.fn.stdpath("data") .. "/mason/packages/bash-debug-adapter/extension/bashdb_dir",
                trace = true,
                file = "${file}",
                program = "${file}",
                cwd = "${workspaceFolder}",
                pathCat = "cat",
                pathBash = "bash",
                pathMkfifo = "mkfifo",
                pathPkill = "pkill",
                args = {},
                argsString = "",
                env = {},
                terminalKind = "integrated",
            },
        }

        dap.adapters.gdb = {
            type = "executable",
            command = "gdb-multiarch",
            args = { "--interpreter=dap", "--eval-command", "set print pretty on" },
        }

        dap.configurations.c = {
            {
                name = "Attach to gdbserver",
                type = "gdb",
                request = "attach",
                target = function()
                    return vim.fn.input("Remote Target (IP:Port): ", "")
                end,
                program = function()
                    return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/", "file")
                end,
                cwd = "${workspaceFolder}",
            },
        }

        -- dap-ui: auto-restore layout on external window resize (WinResized)
        local layouts = require("dapui.windows").layouts
        vim.api.nvim_create_autocmd("WinResized", {
            group = vim.api.nvim_create_augroup("dapui_auto_resize", { clear = true }),
            callback = function()
                local dapui_win_ids = {}
                for _, layout in ipairs(layouts) do
                    vim.list_extend(dapui_win_ids, layout.opened_wins or {})
                end
                for _, changed_win_id in ipairs(vim.v.event.windows or {}) do
                    if vim.tbl_contains(dapui_win_ids, changed_win_id) then
                        for _, layout in ipairs(layouts) do
                            pcall(layout.resize, layout, {})
                        end
                        return
                    end
                end
            end,
        })
    end,
}
