local has_words_before = function()
    local col = vim.api.nvim_win_get_cursor(0)[2]
    if col == 0 then
        return false
    end
    local line = vim.api.nvim_get_current_line()
    return line:sub(col, col):match("[%w_]") ~= nil
end

return {
    {
        "saghen/blink.cmp",
        event = { "InsertEnter", "CmdlineEnter" },
        dependencies = {
            "L3MON4D3/LuaSnip",
            "rafamadriz/friendly-snippets",
            "mayromr/blink-cmp-dap",
        },
        version = "*",
        opts = {
            keymap = {
                preset = "super-tab",

                ["<Tab>"] = {
                    function(cmp)
                        if cmp.is_visible() then
                            return cmp.select_next()
                        end
                    end,
                    function(cmp)
                        local luasnip = require("luasnip")
                        if luasnip.locally_jumpable(1) then
                            return cmp.snippet_forward()
                        end
                    end,
                    function(cmp)
                        if has_words_before() then
                            return cmp.insert_next()
                        end
                    end,
                    "fallback",
                },

                ["<S-Tab>"] = {
                    function(cmp)
                        if cmp.is_visible() then
                            return cmp.select_prev()
                        end
                    end,
                    function(cmp)
                        local luasnip = require("luasnip")
                        if luasnip.locally_jumpable(-1) then
                            return cmp.snippet_backward()
                        end
                    end,
                    "fallback",
                },

                ["<CR>"] = {
                    "select_and_accept",
                    "fallback",
                },
            },
            snippets = {
                preset = "luasnip",
            },
            sources = {
                per_filetype = {
                    lua = { inherit_defaults = true, "lazydev" },
                    ["dap-repl"] = { "dap" },
                },

                providers = {
                    lazydev = {
                        name = "LazyDev",
                        module = "lazydev.integrations.blink",
                        score_offset = 100,
                    },
                    dap = {
                        module = "blink-cmp-dap",
                        name = "DAP",
                    },
                },
            },
            completion = {
                documentation = { auto_show = true },
                accept = { auto_brackets = { enabled = true } },
                list = { selection = { preselect = false } },
            },
            fuzzy = { implementation = "prefer_rust_with_warning" },
            cmdline = {
                completion = {
                    menu = { auto_show = true },
                    list = { selection = { preselect = false } },
                },
            },
        },
    },
}
