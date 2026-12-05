-- return {
--   {
--     "neovim/nvim-lspconfig",
--     opts = {
--       servers = {
--         clangd = {
--           on_attach = function(client, bufnr)
--             client.server_capabilities.signatureHelpProvider = false
--           end,
--         },
--       },
--     },
--   },
-- }
--
return {
  {
    "neovim/nvim-lspconfig",
    init = function()
      vim.api.nvim_create_autocmd("LspAttach", {
        callback = function(args)
          local client = vim.lsp.get_client_by_id(args.data.client_id)

          if client then
            client.server_capabilities.signatureHelpProvider = nil
          end
        end,
      })
    end,
  },
}
