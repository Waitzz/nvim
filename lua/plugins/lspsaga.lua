return {
    "nvimdev/lspsaga.nvim",
    event = "LspAttach",
    opts = {
        finder = {
            keys = {
                toggle_or_open = "<enter>",
                quit = "<esc>",
            },
        },

        outline = {
            layout = "float",
            keys = {
                toggle_or_jump = "<enter>",
                quit = "<esc>",
            },
        },

        callhierarchy = {
            keys = {
                edit = "<enter>",
                quit = "<esc>",
            },
        },

        diagnostic = {
            diagnostic_only_current = true,
        },

        rename = {
            keys = {
                quit = "<esc>",
            },
        },
    },
    keys = {
        { "gd", "<cmd>Lspsaga goto_definition<cr>", desc = "Goto Definition" },
        { "gr", "<cmd>Lspsaga finder<cr>", desc = "Goto References" },
        { "K", "<cmd>Lspsaga hover_doc<cr>", desc = "Hover Doc" },
        { "<leader>ca", "<cmd>Lspsaga code_action<cr>", desc = "Code Action" },
        { "<leader>cr", "<cmd>Lspsaga rename ++project<cr>", desc = "Code Rename (project)" },
        { "gai", "<cmd>Lspsaga incoming_calls<cr>", desc = "Go At Incoming Calls" },
        { "gao", "<cmd>Lspsaga outgoing_calls<cr>", desc = "Go At Outgoing Calls" },
        { "[e", "<cmd>Lspsaga diagnostic_jump_prev<cr>", desc = "Prev Diagnostic" },
        { "]e", "<cmd>Lspsaga diagnostic_jump_next<cr>", desc = "Next Diagnostic" },
    },
}
