return {
    {
        "williamboman/mason.nvim",
        init = function()
            -- spec `init` runs at startup even for lazy plugins, which is
            -- required here: vim.lsp.enable() validates server executables
            -- on startup, long before mason itself would load
            vim.env.PATH = vim.fn.stdpath("data") .. "/mason/bin:" .. vim.env.PATH
        end,
        cmd = { "Mason", "MasonInstall", "MasonUninstall", "MasonUpdate", "MasonLog" },
        opts = {
            ui = {
                icons = {
                    package_installed = "✓",
                    package_pending = "➜",
                    package_uninstalled = "✗",
                },
            },
        },
    },

    {
        "williamboman/mason-lspconfig.nvim",
        dependencies = { "williamboman/mason.nvim" },
        event = "VeryLazy",
        opts = {
            -- servers are enabled manually in lua/lsp.lua
            automatic_enablement = false,
            ensure_installed = {
                "lua_ls",
                "clangd",
                "bashls",
                "pyright",
                "jsonls",
                "asm_lsp",
                "yamlls",
                "rust_analyzer",
                "taplo",
            },
        },
    },

    {
        "WhoIsSethDaniel/mason-tool-installer.nvim",
        dependencies = { "williamboman/mason.nvim" },
        event = "VeryLazy",
        opts = {
            ensure_installed = {
                "stylua",
                "clang-format",
                "shfmt",
                "ruff",
                "prettier",
                "rumdl",
            },
        },
    },
}
