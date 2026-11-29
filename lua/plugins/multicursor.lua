local cursor_stack = {}

local function lineCursor(dir)
    local multicursor = require("multicursor-nvim")
    if #cursor_stack > 0 and cursor_stack[#cursor_stack] == -dir then
        multicursor.lineSkipCursor(dir)
        table.remove(cursor_stack)
    else
        multicursor.lineAddCursor(dir)
        table.insert(cursor_stack, dir)
    end
end

return {
    "jake-stewart/multicursor.nvim",
    keys = {
        {
            "<C-Up>",
            function()
                lineCursor(-1)
            end,
            mode = { "n", "i", "x" },
        },
        {
            "<C-Down>",
            function()
                lineCursor(1)
            end,
            mode = { "n", "i", "x" },
        },
        {
            "<C-q>",
            function()
                require("multicursor-nvim").toggleCursor()
            end,
            mode = { "n", "x" },
        },
    },
    config = function()
        local multicursor = require("multicursor-nvim")

        multicursor.setup()

        multicursor.addKeymapLayer(function(keymap)
            keymap({ "n" }, "<ESC>", function()
                if not multicursor.cursorsEnabled() then
                    multicursor.enableCursors()
                else
                    multicursor.clearCursors()
                    cursor_stack = {}
                end
            end)
        end)
    end,
}
