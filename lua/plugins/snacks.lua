local has_lazygit = vim.fn.executable("lazygit") == 1

local keys = {
    -- picker
    -- ,f group: find
    {
        "<leader>ff",
        function()
            Snacks.picker.files()
        end,
        desc = "Find Files",
    },
    {
        "<leader><space>",
        function()
            Snacks.picker.files()
        end,
        desc = "Find Files",
    },
    {
        "<leader>fr",
        function()
            Snacks.picker.recent()
        end,
        desc = "Find Recent Files",
    },
    {
        "<leader>fb",
        function()
            Snacks.picker.buffers()
        end,
        desc = "Find Buffers",
    },
    {
        "<leader>,",
        function()
            Snacks.picker.buffers()
        end,
        desc = "Find Buffers",
    },

    -- ,s group: search
    {
        "<leader>/",
        function()
            Snacks.picker.grep()
        end,
        desc = "Grep",
    },
    {
        "<leader>sg",
        function()
            Snacks.picker.grep()
        end,
        desc = "Search Grep",
    },
    {
        "<leader>sw",
        function()
            Snacks.picker.grep_word()
        end,
        mode = { "n", "x" },
        desc = "Search Word or Selection",
    },
    {
        "<leader>ss",
        function()
            Snacks.picker.lsp_symbols()
        end,
        desc = "Search Symbols (document)",
    },
    {
        "<leader>sS",
        function()
            Snacks.picker.lsp_workspace_symbols()
        end,
        desc = "Search Symbols (workspace)",
    },

    -- terminal
    {
        "<F12>",
        function()
            Snacks.terminal.toggle(nil, { win = { style = "float", border = "rounded" } })
        end,
        mode = { "n", "t" },
        desc = "Toggle Terminal",
    },

    -- explorer
    {
        "<leader>e",
        function()
            Snacks.explorer()
        end,
        desc = "Toggle Explorer",
    },

    -- buffers
    {
        "<leader>bd",
        function()
            Snacks.bufdelete()
        end,
        desc = "Delete Buffer",
    },
}

-- lazygit (aligned with LazyVim)
if has_lazygit then
    vim.list_extend(keys, {
        {
            "<leader>gg",
            function()
                Snacks.lazygit({ cwd = Snacks.git.get_root() })
            end,
            desc = "Lazygit (Root Dir)",
        },
        {
            "<leader>gG",
            function()
                Snacks.lazygit()
            end,
            desc = "Lazygit (cwd)",
        },
    })
end

return {
    "folke/snacks.nvim",
    priority = 1000,
    lazy = false,
    opts = {
        dashboard = {
            enabled = true,
            sections = {
                { section = "header" },
                { icon = " ", title = "Keymaps", section = "keys", indent = 2, padding = 1 },
                { icon = " ", title = "Projects", section = "projects", indent = 2, padding = 1 },
                { icon = " ", title = "Recent Files", section = "recent_files", cwd = true, indent = 2, padding = 1 },
                { section = "startup" },
            },
        },

        explorer = {
            enabled = true,
        },

        words = {
            enabled = true,
        },

        notifier = {
            enabled = true,
        },

        lazygit = {
            enabled = has_lazygit,
        },

        picker = {
            sources = {
                explorer = {
                    layout = { layout = { position = "right" } },
                    auto_close = true,
                },
            },
        },
    },
    keys = keys,
    init = function()
        -- dashboard
        vim.api.nvim_create_user_command("Dashboard", function()
            Snacks.dashboard()
        end, {})
    end,
}
