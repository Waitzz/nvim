-- colorscheme is applied here: change the flavour in config() below
return {
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000,
    opts = {
        auto_integrations = true,
        integrations = {
            noice = true,
        },
    },
    config = function(_, opts)
        require("catppuccin").setup(opts)
        vim.cmd.colorscheme("catppuccin-mocha")
    end,
}
