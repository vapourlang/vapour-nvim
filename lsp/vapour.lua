-- Neovim >= 0.11: enable with `vim.lsp.enable("vapour")`
-- override with `vim.lsp.config("vapour", { ... })`
return {
	cmd = { "vapour", "-lsp" },
	filetypes = { "vapour" },
	root_markers = { "DESCRIPTION", ".git" },
}
