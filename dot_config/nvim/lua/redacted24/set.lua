vim.opt.nu = true
vim.opt.relativenumber = true

vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.smartindent = true
-- vim.opt.autoindent = true

vim.cmd([[
    filetype indent on
    filetype plugin on
]])

vim.opt.wrap = false

vim.opt.swapfile = false
vim.opt.backup = false
vim.opt.undodir = os.getenv("HOME") .. "/.vim/undodir"
vim.opt.undofile = true

vim.opt.hlsearch = false
vim.opt.incsearch = true

vim.opt.termguicolors = true

vim.opt.scrolloff = 7

vim.opt.showmode = false

vim.opt.updatetime = 50

vim.opt.colorcolumn = "80"

vim.opt.ruler = true

vim.g.mapleader = " "

vim.g.netrw_bufsettings = "noma nomod nonu nobl wrap ro nornu"

vim.opt.signcolumn = 'yes'

-- temp markdown override
vim.api.nvim_create_autocmd({ "FileType", "BufWinEnter" }, {
    pattern = { "markdown", "*.md" },
    callback = function()
        vim.opt_local.wrap = true
        vim.opt_local.linebreak = true
    end,
})
