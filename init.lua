local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
	vim.fn.system({
		"git",
		"clone",
		"--filter=blob:none",
		"https://github.com/folke/lazy.nvim.git",
		"--branch=stable", -- latest stable release
		lazypath,
	})
end
vim.opt.rtp:prepend(lazypath)
vim.g.copilot_node_command = '~/.nvm/versions/node/v22.16.0/bin/node'
vim.g.copilot_settings = { selectedCompletionModel = 'gpt-41-copilot' }

require("vim-options")

if not vim.g.vscode then
  local opts = {}
  require("lazy").setup("plugins")
end
