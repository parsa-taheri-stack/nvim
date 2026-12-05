-- return {
--   {
--     "mfussenegger/nvim-dap",
--     opts = function()
--       local dap = require("dap")
--       dap.configurations.c = {
--         {
--           name = "Launch File",
--           type = "codelldb",
--           request = "launch",
--           program = function()
--             return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/", "file")
--           end,
--           cwd = "${workspaceFolder}",
--           stopOnEntry = false,
--         },
--       }
--       dap.configurations.cpp = dap.configurations.c
--     end,
--   },
-- }
-- return {
--   {
--     "mfussenegger/nvim-dap",
--     opts = function()
--       local dap = require("dap")
--
--       -- یافتن مسیر codelldb از طریق Mason
--       local mason_registry = require("mason-registry")
--       local codelldb_root = mason_registry.get_package("codelldb"):get_install_path()
--       local codelldb_path = codelldb_root .. "/extension/adapter/codelldb"
--       local liblldb_path = codelldb_root .. "/extension/lldb/lib/liblldb.so"
--
--       dap.adapters.codelldb = {
--         type = "server",
--         port = "${port}",
--         executable = {
--           command = codelldb_path,
--           args = { "--port", "${port}", "--liblldb", liblldb_path },
--         },
--       }
--
--       local function compile_and_get_binary()
--         local current_file = vim.fn.expand("%:p")
--         local output_binary = vim.fn.expand("%:p:r")
--
--         local cmd = string.format("gcc -g -O0 %s -o %s", vim.fn.shellescape(current_file),
--           vim.fn.shellescape(output_binary))
--
--         print("Compiling " .. vim.fn.expand("%:t") .. "...")
--         local compile_result = vim.fn.system(cmd)
--
--         if vim.v.shell_error ~= 0 then
--           vim.notify("Compilation failed:\n" .. compile_result, vim.log.levels.ERROR)
--           return nil
--         end
--
--         vim.notify("Compilation successful!", vim.log.levels.INFO)
--         return output_binary
--       end
--
--       local c_cpp_config = {
--         {
--           name = "Compile & Debug Current File",
--           type = "codelldb",
--           request = "launch",
--           program = function()
--             return compile_and_get_binary()
--           end,
--           cwd = "${workspaceFolder}",
--           stopOnEntry = false,
--         },
--       }
--
--       dap.configurations.c = c_cpp_config
--       dap.configurations.cpp = c_cpp_config
--     end,
--   },
-- }
return {
  -- ۱. غیرفعال کردن بسته شدن خودکار UI
  -- {
  --   "rcarriga/nvim-dap-ui",
  --   dependencies = { "mfussenegger/nvim-dap", "nvim-neotest/nvim-nio" },
  --   config = function(_, opts)
  --     local dap = require("dap")
  --     local dapui = require("dapui")
  --
  --     dapui.setup(opts)
  --
  --     dap.listeners.after.event_initialized["dapui_config"] = function()
  --       dapui.open()
  --     end
  --
  --     -- عدم بسته شدن UI بعد از اتمام برنامه
  --     dap.listeners.before.event_terminated["dapui_config"] = nil
  --     dap.listeners.before.event_exited["dapui_config"] = nil
  --   end,
  -- },

  -- ۲. تنظیم صحیح codelldb و نمایش خروجی
  {
    "mfussenegger/nvim-dap",
    opts = function()
      local dap = require("dap")

      local mason_registry = require("mason-registry")
      local codelldb_root = mason_registry.get_package("codelldb"):get_install_path()
      local codelldb_path = codelldb_root .. "/extension/adapter/codelldb"
      local liblldb_path = codelldb_root .. "/extension/lldb/lib/liblldb.so"

      dap.adapters.codelldb = {
        type = "server",
        port = "${port}",
        executable = {
          command = codelldb_path,
          args = { "--port", "${port}", "--liblldb", liblldb_path },
        },
      }

      local function compile_and_get_binary()
        local current_file = vim.fn.expand("%:p")
        local output_binary = vim.fn.expand("%:p:r")

        local cmd = string.format("gcc -g -O0 %s -o %s", vim.fn.shellescape(current_file),
          vim.fn.shellescape(output_binary))

        print("Compiling " .. vim.fn.expand("%:t") .. "...")
        local compile_result = vim.fn.system(cmd)

        if vim.v.shell_error ~= 0 then
          vim.notify("Compilation failed:\n" .. compile_result, vim.log.levels.ERROR)
          return nil
        end

        vim.notify("Compilation successful!", vim.log.levels.INFO)
        return output_binary
      end

      local c_cpp_config = {
        {
          name = "Compile & Debug Current File",
          type = "codelldb",
          request = "launch",
          program = function()
            return compile_and_get_binary()
          end,
          cwd = "${workspaceFolder}",
          stopOnEntry = false,
          runInTerminal = true, -- خروجی را در ترمینال Neovim اجرا می‌کند تا EOF ندهد
        },
      }

      dap.configurations.c = c_cpp_config
      dap.configurations.cpp = c_cpp_config
    end,
  },
}
