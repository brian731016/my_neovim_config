vim.o.number=true
vim.o.relativenumber=true
vim.o.cursorline=true
vim.o.showmode=false

-- tab and indentation
vim.o.expandtab=true
vim.o.softtabstop=4
vim.o.tabstop=4
vim.o.smartindent=true
vim.o.shiftwidth=4

vim.o.clipboard="unnamed"

vim.api.nvim_create_autocmd("InsertEnter", {
    callback = function()
        vim.opt.relativenumber = false
        vim.opt.number = true
    end,
})
vim.api.nvim_create_autocmd("InsertLeave", {
    callback = function()
        vim.opt.relativenumber = true
    end,
})

vim.o.undofile=true
vim.o.undodir=vim.fn.expand("~/.nvim/undo")
