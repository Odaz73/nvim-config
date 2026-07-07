return {
    -- =========================
    -- GIT
    -- =========================

    {
        "tpope/vim-fugitive",
        cmd = { "Git", "G", "Gwrite", "Gread" },
    },

    {
        "lewis6991/gitsigns.nvim",
        event = { "BufReadPre", "BufNewFile" },
        config = function()
            require("gitsigns").setup()
        end,
    },

    -- =========================
    -- OSC52 COPY
    -- =========================

    {
        "ojroques/nvim-osc52",
        config = function()
            local osc52 = require("osc52")

            vim.keymap.set("n", "<leader>y", osc52.copy_operator, { expr = true })
            vim.keymap.set("n", "<leader>yy", "<leader>y_", { remap = true })
            vim.keymap.set("v", "<leader>y", osc52.copy_visual)
        end,
    },

    -- =========================
    -- MASON (LSP INSTALLER)
    -- =========================

    {
        "williamboman/mason.nvim",
        config = function()
            require("mason").setup()
        end,
    },

    {
        "williamboman/mason-lspconfig.nvim",
        dependencies = { "williamboman/mason.nvim" },
        config = function()
            require("mason-lspconfig").setup({
                ensure_installed = {
                    "lua_ls",
                    "pyright",
                    "rust_analyzer",
                    "clangd",
                    "jsonls",
                    "zls",
                },
                automatic_installation = true,
            })
        end,
    },

    -- =========================
    -- CSS COLOR HIGHLIGHTS (NEW)
    -- =========================

    {
        "brenoprata10/nvim-highlight-colors",
        event = { "BufReadPre", "BufNewFile" },
        config = function()
            require("nvim-highlight-colors").setup({
                render = "background", -- or "foreground" or "virtual"
                enable_named_colors = true,
                enable_tailwind = true,
            })
        end,
    },
}
