return {
    -- go.nvim: Rich Go development experience (test runner, struct tags, code gen, etc.)
    {
        "ray-x/go.nvim",
        dependencies = {
            "ray-x/guihua.lua", -- floating window UI
            "neovim/nvim-lspconfig",
            "nvim-treesitter/nvim-treesitter",
        },
        config = function()
            require("go").setup({
                go = "go",
                gofmt = "gofumpt",    -- use gofumpt for stricter formatting
                max_line_len = 120,
                tag_transform = false,
                gotests_template = "",
                gotests_template_dir = "",
                comment_placeholder = "   ",
                icons = { breakpoint = "🧘", currentpos = "🏃" },
                verbose = false,
                lsp_cfg = false,       -- we manage gopls ourselves via lsp-config.lua
                lsp_gofumpt = true,
                lsp_on_attach = false, -- ditto
                dap_debug = true,
                dap_debug_keymap = true,
                dap_debug_gui = true,
                dap_debug_vt = true,
                run_in_floaterm = false,
                -- Format + organize imports on save
                lsp_document_formatting = false, -- conform handles it
                null_ls_document_formatting_disable = false,
                -- Diagnostic signs
                diagnostic = {
                    hdlr = false,
                    underline = true,
                    update_in_insert = false,
                    signs = true,
                    virtual_text = { space = 4, prefix = "●" },
                },
            })

            -- Format on save via go.nvim (org imports + fmt)
            local format_sync_grp = vim.api.nvim_create_augroup("GoImport", {})
            vim.api.nvim_create_autocmd("BufWritePre", {
                pattern = "*.go",
                callback = function()
                    require("go.format").goimports()
                end,
                group = format_sync_grp,
            })
        end,
        event = { "CmdlineEnter" },
        ft = { "go", "gomod", "gowork", "gotmpl" },
        build = ':lua require("go.install").update_all_sync()', -- install/update binaries
    },

    -- go.nvim needs guihua for floating windows
    {
        "ray-x/guihua.lua",
        build = "cd lua/fzy && make",
    },

    -- DAP for Go debugging
    {
        "mfussenegger/nvim-dap",
        optional = true,
    },
    {
        "rcarriga/nvim-dap-ui",
        optional = true,
    },
    {
        "theHamsta/nvim-dap-virtual-text",
        optional = true,
    },
}
