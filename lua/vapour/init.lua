local M = {}

M.defaults = {
	cmd = { "vapour", "-lsp" },
	filetypes = { "vapour" },
	root_markers = { "DESCRIPTION", ".git" },
}

local group = vim.api.nvim_create_augroup("vapour_lsp", { clear = true })

-- warn once, when a vapour file is opened, rather than at startup
-- so users who never open vapour files are not bothered
local function warn_missing(config)
	vim.api.nvim_create_autocmd("FileType", {
		group = group,
		pattern = config.filetypes,
		once = true,
		callback = function()
			vim.notify(
				("vapour: `%s` is not executable, the language server is not started"):format(config.cmd[1]),
				vim.log.levels.WARN
			)
		end,
	})
end

local function find_root(bufnr, markers)
	local name = vim.api.nvim_buf_get_name(bufnr)
	if name == "" then
		return nil
	end

	local found = vim.fs.find(markers, { upward = true, path = vim.fs.dirname(name) })[1]
	if found then
		return vim.fs.dirname(found)
	end

	return vim.fs.dirname(name)
end

-- Neovim < 0.11: start the client ourselves
local function start_on_filetype(config)
	vim.api.nvim_create_autocmd("FileType", {
		group = group,
		pattern = config.filetypes,
		callback = function(args)
			local start = vim.tbl_extend("force", {}, config, {
				name = "vapour",
				root_dir = find_root(args.buf, config.root_markers),
			})
			start.filetypes = nil
			start.root_markers = nil

			vim.lsp.start(start, { bufnr = args.buf })
		end,
	})
end

--- Set up the vapour language server.
--- @param opts table|nil client configuration, e.g.: cmd, capabilities, on_attach, init_options
M.setup = function(opts)
	local config = vim.tbl_deep_extend("force", M.defaults, opts or {})

	-- calling setup again replaces the previous autocmds
	vim.api.nvim_clear_autocmds({ group = group })

	if type(config.cmd) == "table" and vim.fn.executable(config.cmd[1]) ~= 1 then
		warn_missing(config)
		return
	end

	if vim.lsp.config and vim.lsp.enable then
		vim.lsp.config("vapour", config)
		vim.lsp.enable("vapour")
		return
	end

	start_on_filetype(config)
end

return M
