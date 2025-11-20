return {
    "chipsenkbeil/distant.nvim",
    branch = 'v0.3',
    config = function()
        require('distant'):setup({
            servers={
               ['*']={
                    lsp = {
                        ["My Project"] = {
                            -- cmd = {"/sbin/clangd"},
                            cmd = {"/sbin/pyright-langserver --stdio"},
                            root_dir = "/tmp2/b12902041",
                            -- file_types = {"c","cpp"},
                        }
                    }
                }
            }
        })
    end,
}
-- run this command on the remote server (example.com) to install distant on the remote machine
-- ssh example.com 'curl -L https://sh.distant.dev | sh -s -- --on-conflict overwrite'
