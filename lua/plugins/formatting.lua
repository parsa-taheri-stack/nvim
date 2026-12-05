return {
  {
    "stevearc/conform.nvim",
    opts = {
      format_on_save = {
        timeout_ms = 3000,
        lsp_fallback = true,
      },

      formatters_by_ft = {
        javascript = { "prettier" },
        javascriptreact = { "prettier" },
        typescript = { "prettier" },
        typescriptreact = { "prettier" },

        css = { "prettier" },
        scss = { "prettier" },
        less = { "prettier" },

        html = { "prettier" },
        json = { "prettier" },
        jsonc = { "prettier" },
        yaml = { "prettier" },
        markdown = { "prettier" },

        lua = { "stylua" },

        python = { "ruff_format" },

        go = { "gofmt" },

        rust = { "rustfmt" },

        sh = { "shfmt" },
        bash = { "shfmt" },
      },
    },
  },
}
