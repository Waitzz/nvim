return {
    "olimorris/codecompanion.nvim",
    dependencies = {
        "nvim-lua/plenary.nvim",
        "lalitmee/codecompanion-spinners.nvim",
    },
    cmd = {
        "CodeCompanion",
        "CodeCompanionActions",
        "CodeCompanionChat",
        "CodeCompanionCodeReview",
    },
    init = function()
        vim.cmd([[cab cc CodeCompanion]])
    end,
    opts = {
        display = {
            chat = {
                window = {
                    position = "right",
                    width = 0.3,
                    opts = {
                        number = false,
                    },
                },

                input = {
                    layout = "split",
                    height = 8,
                },

                fold_context = true,
                start_in_insert_mode = true,
            },
        },

        interactions = {
            chat = {
                adapter = "opencode",
            },
            inline = {
                adapter = "opencode",
            },
        },

        adapters = {
            acp = {
                extend = {
                    opencode = {
                        env = {
                            OPENCODE_CONFIG_CONTENT = vim.json.encode({
                                permission = {
                                    edit = "ask",
                                    bash = "allow",
                                },
                            }),
                        },
                    },
                },
            },
        },

        extensions = {
            spinner = {
                opts = {
                    style = "lualine",
                },
            },
        },
    },
    keys = {
        { "<C-a>", "<cmd>CodeCompanionActions<cr>", mode = { "n", "v" }, desc = "CodeCompanion Actions" },
        { "<LocalLeader>a", "<cmd>CodeCompanionChat Toggle<cr>", mode = { "n", "v" }, desc = "CodeCompanion Chat" },
        { "ga", "<cmd>CodeCompanionChat Add<cr>", mode = "v", desc = "CodeCompanion Add Selection" },
        { "<LocalLeader>r", "<cmd>CodeCompanionCodeReview<cr>", desc = "CodeCompanion Review" },
    },
}
