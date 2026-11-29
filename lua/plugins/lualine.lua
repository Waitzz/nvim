return {
    "nvim-lualine/lualine.nvim",
    event = "VeryLazy",
    init = function()
        -- hide the statusline until lualine loads (avoids flicker)
        vim.g.lualine_laststatus = vim.o.laststatus
        if vim.fn.argc(-1) > 0 then
            vim.o.statusline = " "
        else
            vim.o.laststatus = 0
        end
    end,
    opts = function(_, opts)
        vim.o.laststatus = vim.g.lualine_laststatus

        opts.options = opts.options or {}
        opts.options.globalstatus = vim.o.laststatus == 3
        -- hide statusline on the dashboard
        opts.options.disabled_filetypes = { statusline = { "snacks_dashboard" } }

        local lualine_c = {
            {
                "filename",
                path = 1,
            },
        }

        local spinner_ok, spinner = pcall(require, "codecompanion._extensions.spinner.styles.lualine")
        if spinner_ok then
            table.insert(lualine_c, spinner.get_lualine_component())
        end

        opts.sections = {
            lualine_c = lualine_c,
        }
    end,
}
