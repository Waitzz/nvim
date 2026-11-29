return {
    "windwp/nvim-autopairs",
    event = "InsertEnter",
    opts = {
        enable_check_bracket_line = false,
        ignored_next_char = "[%w%.]", -- will ignore alphanumeric and `.` symbol
        fast_wrap = {
            cursor_pos_before = false,
        },
    },
}
