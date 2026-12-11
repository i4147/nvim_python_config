vim.api.nvim_create_autocmd("TextYankPost", {
	callback = function()
		vim.hl.on_yank()
	end,
})

vim.api.nvim_create_autocmd("FileType", {
	pattern = "python",
	callback = function()
		vim.opt_local.colorcolumn = "88"
	end,
})

vim.api.nvim_create_autocmd({ "VimLeave", "VimSuspend" }, {
	callback = function()
		vim.opt.guicursor = "a:ver25"
	end,
})

vim.api.nvim_create_autocmd("VimLeave", {
	callback = function()
		io.stdout:write("\27[4 q") -- steady underline
	end,
})
