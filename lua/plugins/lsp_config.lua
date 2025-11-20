-- lsp reference: https://wiki.archlinux.org/title/Language_Server_Protocol
return {
    {
        "mason-org/mason.nvim",
        config = function()
            require("mason").setup()
        end
    },
    -- {
    --     "mason-org/mason-lspconfig.nvim",
    --     opts = {
    --         auto_install = true,
    --     },
    --     dependencies = {
    --         { "mason-org/mason.nvim", opts = {} },
    --         "neovim/nvim-lspconfig",
    --     },
    --     config = function()
    --         require("mason-lspconfig").setup({
    --             ensure_installed = { "lua_ls", "pyright" , "html", "ts_ls"}
    --         })
    --     end,
    -- },
    {
        "neovim/nvim-lspconfig",
        dependencies = {
            "hrsh7th/nvim-cmp",
            "hrsh7th/cmp-nvim-lsp",
            "hrsh7th/cmp-buffer",
        },
        config = function()
            -- local lspconfig = require("lspconfig") -- this was deprecated in nvim-0.11
            -- local capabilities = require('cmp_nvim_lsp').default_capabilities()
            -- lspconfig.lua_ls.setup({
            --     capabilities = capabilities
            -- })
            -- lspconfig.html.setup({
            --     capabilities = capabilities
            -- })
            -- lspconfig.pyright.setup({
            --     capabilities = capabilities
            -- })
            -- lspconfig.clangd.setup({
            --     cmd = { "/opt/homebrew/opt/llvm/bin/clangd" },
            --     capabilities = capabilities
            -- })
            -- lspconfig.ts_ls.setup({
            --     capabilities = capabilities
            -- })

            -- vim.lsp.config("clangd", {
            --     cmd = { "/opt/homebrew/opt/llvm/bin/clangd" },
            -- })
            -- vim.lsp.config("clangd", {
            --     cmd = { "/usr/bin/clangd" },
            -- })
            -- vim.lsp.config("verible", {
            --     cmd = { "/opt/homebrew/bin/verible-verilog-ls" },
            -- })
            vim.lsp.enable("lua_ls")
            vim.lsp.enable("html")
            vim.lsp.enable("pyright")
            vim.lsp.enable("clangd")
            vim.lsp.enable("ts_ls")
            -- vim.lsp.enable("svls")

            -- c/c++ std for clangd
            -- vim.lsp.config.clangd={
            --     init_options = {
            --         fallbackFlags = { "--std=c++17" },  -- can only use either for C or C++
            --     },
            -- }
            --

            vim.keymap.set('n', 'gd', vim.lsp.buf.definition, {})
            vim.keymap.set('n', '<leader>ca', vim.lsp.buf.code_action, {})
            vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, { desc = "LSP Rename" })
            vim.keymap.set("n", "]d", vim.diagnostic.goto_next)
            vim.keymap.set("n", "[d", vim.diagnostic.goto_prev)
            vim.diagnostic.config({
                virtual_text = {
                    prefix = "●",      -- 你可以改成 ">>", "", "⚠", "✗" 等
                    spacing = 4,
                },
                signs = true,        -- 左邊的 signcolumn 會有錯誤圖示
                underline = true,    -- 錯誤/警告底線
                update_in_insert = false, -- insert mode 不要更新（避免干擾）
                severity_sort = true,
            })
        end,
    }
}
