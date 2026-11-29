return {
    "nvim-mini/mini.trailspace",
    event = "VeryLazy",
    opts = {},
    init = function()
        vim.api.nvim_create_user_command("MiniTrailspace", function()
            require("mini.trailspace").trim()
        end, {})
    end,
}
