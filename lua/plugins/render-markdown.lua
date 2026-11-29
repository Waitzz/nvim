return {
    "MeanderingProgrammer/render-markdown.nvim",
    ft = { "markdown", "codecompanion" },
    opts = {
        file_types = { "markdown", "codecompanion" },
        overrides = {
            buflisted = {
                [false] = { enabled = false },
            },
            filetype = {
                codecompanion = {
                    enabled = true,
                    anti_conceal = {
                        enabled = true,
                        disabled_modes = { "n" },
                    },
                    win_options = {
                        concealcursor = { rendered = "n" },
                    },
                },
            },
        },
    },
}
