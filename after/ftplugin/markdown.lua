vim.opt_local.tabstop = 2
vim.opt_local.softtabstop = 2
vim.opt_local.foldtext = ''

local pairs = pcall(require, 'mini.pairs')
if pairs then
    require('mini.pairs').unmap_buf(0, 'i', '{', '{}')
end
