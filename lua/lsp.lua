-- per-server settings live in lsp/<server>.lua (auto-discovered)
-- server configs shipped by nvim-lspconfig are used as defaults
-- no explicit capabilities: nvim's built-in defaults already advertise
-- snippetSupport etc., so nothing needs injecting here
vim.lsp.enable({
    "lua_ls",
    "clangd",
    "bashls",
    "pyright",
    "jsonls",
    "asm_lsp",
    "rust_analyzer",
    "taplo",
    "yamlls",
    "rumdl",
})
