-- Options are automatically loaded before lazy.nvim startup.
require("config.remote_clipboard").setup()

vim.opt.relativenumber = true
vim.g.autoformat = true

-- vim.opt.whichwrap:append(¨<,>,[,],h,l¨)
vim.opt.whichwrap:append("<,>,[,],h,l")
-- local function left()
--   if vim.fn.col(".") == 1 then
--     vim.cmd("normal! k$")
--   else
--     vim.cmd("normal! h")
--   end
-- end
--
-- local function right()
--   local col = vim.fn.col(".")
--   local line_length = vim.fn.col("$")
--
--   if col >= line_length then
--     vim.cmd("normal! j0")
--   else
--     vim.cmd("normal! l")
--   end
-- end
--
-- vim.keymap.set("n", "h", left)
-- vim.keymap.set("n", "<Left>", left)
--
-- vim.keymap.set("i", "<Left>", left)
--
--
-- vim.keymap.set("n", "l", right)
-- vim.keymap.set("n", "<Right>", right)
--
-- vim.keymap.set("i", "<Right>", right)
--
vim.diagnostic.enable(false)

-- UTF-8
vim.opt.encoding = "utf-8"
vim.opt.fileencoding = "utf-8"

-- Persian shaping
vim.opt.arabicshape = true
vim.opt.delcombine = true

-- Do not force entire programming buffers to RTL
vim.opt.arabic = false
vim.opt.rightleft = false

-- System keyboard handles language switching
vim.opt.keymap = ""
vim.opt.iminsert = 0
vim.opt.imsearch = 0
