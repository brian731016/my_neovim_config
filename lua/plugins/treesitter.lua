return {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    config = function () 
        local configs = require("nvim-treesitter.configs")

        configs.setup({
            ensure_installed = { "c", "cpp", "python", "lua", "javascript", "html" },
            sync_install = false,
            highlight = {
                enable = true,
                disable = function(lang, buf)
                    local max_filesize = 250 * 1024 -- 100 KB
                    local ok, stats = pcall(vim.loop.fs_stat, vim.api.nvim_buf_get_name(buf))
                    return ok and stats and stats.size > max_filesize
                end, 
            },
            indent = {
                enable = true,
                disable = {"c", "cpp"}
            },  
        })
--         vim.o.foldmethod = "expr"
--         vim.o.foldexpr = "nvim_treesitter#foldexpr()"
--         vim.o.foldlevel = 99
--         vim.o.foldenable = true
    end
}
