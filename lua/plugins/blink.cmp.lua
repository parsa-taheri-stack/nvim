-- return {
--   "saghen/blink.cmp",
--   opts = {
--     completion = {
--       menu = { auto_show = false, scrollbar = false }, -- Do not ashow menu while typing
--       ghost_text = { enabled = false },                -- Turn off the "shadow" text
--
--       documentation = {
--         auto_show = false,
--       },
--     },
--   },
--   keymap = {
--     preset = "defaults", -- Clear defaults to avoid conflicts
--     ["<Down>"] = { "select_next", "fallback" },
--     ["<Up>"] = { "select_prev", "fallback" },
--     ["<CR>"] = { "accept", "fallback" },
--     ["<C-space>"] = { "show", "show_documentation", "hide_documentation" },
--   },
-- }
return {
  "saghen/blink.cmp",
  opts = {
    completion = {
      menu = {
        auto_show = false,
        scrollbar = false,
      },
      trigger = {
        show_on_keyword = false,
        show_on_trigger_character = false,
      },
      ghost_text = {
        enabled = false,
      },

      documentation = {
        auto_show = false,
      },
    },

    signature = {
      enabled = false,
    },
    sources = {
      default = { "lsp", "path", "buffer" },
    },

    keymap = {
      preset = "none",

      ["<C-space>"] = { "show" },
      ["<Down>"] = { "select_next", "fallback" },
      ["<Up>"] = { "select_prev", "fallback" },
      ["<CR>"] = { "accept", "fallback" },
    },
  },
}
