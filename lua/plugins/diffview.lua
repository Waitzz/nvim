return {
    "dlyongemallo/diffview-plus.nvim",
    cmd = { "DiffviewOpen", "DiffviewClose", "DiffviewFileHistory" },
    opts = {
        keymaps = {
            view = {
                { "n", "q", "<cmd>DiffviewClose<cr>", { desc = "Close Diffview" } },
            },
            file_panel = {
                { "n", "q", "<cmd>DiffviewClose<cr>", { desc = "Close Diffview" } },
            },
            file_history_panel = {
                { "n", "q", "<cmd>DiffviewClose<cr>", { desc = "Close Diffview" } },
            },
        },
    },
    keys = {
        -- ,g group: git
        {
            "<leader>gd",
            function()
                if next(require("diffview.lib").views) == nil then
                    vim.cmd("DiffviewOpen")
                else
                    vim.cmd("DiffviewClose")
                end
            end,
            desc = "Git Diff (toggle)",
        },
        {
            "<leader>gD",
            function()
                local branch = vim.fn.trim(vim.fn.system("git branch --show-current"))
                if vim.v.shell_error ~= 0 or branch == "" then
                    vim.notify("Not on a git branch", vim.log.levels.WARN)
                    return
                end
                vim.cmd("DiffviewOpen origin/" .. branch)
            end,
            desc = "Git Diff (origin)",
        },
        { "<leader>gf", "<cmd>DiffviewFileHistory %<cr>", desc = "Git File History" },
        { "<leader>gl", "<cmd>DiffviewFileHistory<cr>", desc = "Git Log" },
    },
}
