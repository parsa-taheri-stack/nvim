return {
  {
    "saghen/blink.cmp",
    opts = {
      appearance = {
        nerd_font_variant = "mono",
        kind_icons = {
          Text = "󰉿",
          Method = "󰆧",
          Function = "󰊕",
          Constructor = "",
          Field = "󰜢",
          Variable = "󰀫",
          Class = "󰠱",
          Interface = "",
          Module = "",
          Property = "󰜢",
          Unit = "",
          Value = "󰎠",
          Enum = "",
          EnumMember = "",
          Keyword = "󰌋",
          Snippet = "",
          Color = "󰏘",
          File = "󰈙",
          Reference = "󰈇",
          Folder = "󰉋",
          Constant = "󰏿",
          Struct = "󰙅",
          Event = "",
          Operator = "󰆕",
          TypeParameter = "󰅲",
        },
      },

      completion = {
        menu = {
          border = "rounded",
          scrollbar = false,

          draw = {
            gap = 1,
            padding = 1,

            columns = {
              { "kind_icon" },
              { "label",    gap = 1 },
            },
          },
        },

        documentation = {
          window = {
            border = "rounded",
          },
        },
      },
    },
  },
}
