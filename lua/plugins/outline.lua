return {
    "hedyhli/outline.nvim",
    cmd = { "Outline", "OutlineOpen" },
    opts = {
        outline_window = {
            position = "left",
            width = 30,
            relative_width = false,
            auto_close = true,
        },

        outline_items = {
            show_symbol_details = false,
        },
    },
    keys = {
        { "<leader>cs", "<cmd>Outline<cr>", desc = "Code Symbols (outline)" },
    },
}
