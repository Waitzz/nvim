-- delete default mapping from v0.11.0
vim.keymap.del("n", "grr", {})
vim.keymap.del("n", "gri", {})
vim.keymap.del("x", "gra", {})
vim.keymap.del("n", "gra", {})
vim.keymap.del("n", "grn", {})

-- delete default mapping from v0.11.3, backport of #34642
vim.keymap.del("n", "grt", {})

-- delete default mapping from v0.12.0, #37689
vim.keymap.del("n", "grx", {})
