vim.o.foldmethod = "indent"
-- vim.o.foldexpr = "nvim_treesitter#foldexpr()"
vim.o.foldlevel = 99
vim.o.foldenable = true
vim.o.foldcolumn = "0"

vim.keymap.set("n", "<leader>tf", function()
    toggleFoldCol()
end, { noremap = true })

local toBool = {
    ["1"] = true,
    ["0"] = false
}
function toggleFoldCol()
    if toBool[vim.opt.foldcolumn:get()] then
        vim.o.foldcolumn = "0"
    else
        vim.o.foldcolumn = "1"
    end
end
