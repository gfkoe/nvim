return {
    "stevearc/conform.nvim",
    event = {
        "BufReadPre",
        "BufNewFile",
    },
    config = function()
        local conform = require("conform")

        conform.setup({
            formatters_by_ft = {
                lua = { "stylua" },
                javascript = { "prettierd", "prettier", stop_after_first = true },
                typescript = { "prettierd", "prettier", stop_after_first = true },
                javascriptreact = { "prettierd", "prettier" },
                typescriptreact = { "prettierd", "prettier" },
                css = { "prettierd", "prettier" },
                html = { "prettierd", "prettier" },
                json = { "prettierd", "prettier" },
                markdown = { "prettierd", "prettier" },
                go = { "gofmt", "gofumpt" },
                gomod = { "goimports" },
                terraform = { "terraform" },
                cs = { "csharpier" },
            },
            formatters = {
                prettier = {
                    require_cwd = true,
                },
                prettierd = {
                    require_cwd = true,
                },
                terraform = {
                    args = { "fmt", "-no-color", "-" },
                },
            },
            format_on_save = function(bufnr)
                if vim.bo[bufnr].filetype == "cs" then
                    return
                end
                return {
                    lsp_fallback = "fallback",
                    async = false,
                    timeout_ms = 2000,
                }
            end,
        })

        vim.keymap.set({ "n", "v" }, "<leader>mp", function()
            conform.format({
                lsp_fallback = true,
                async = false,
                timeout_ms = 2000,
            })
        end, { desc = "Format file or range (in visual mode)" })
    end,
}
