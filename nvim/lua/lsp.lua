vim.lsp.config('*', {
    root_markers = { '.git' },
})
vim.lsp.enable("clangd")
vim.lsp.enable("gopls")
vim.lsp.enable({"ty","ruff"})
vim.lsp.enable("lua_ls")
vim.lsp.enable("texlab")
