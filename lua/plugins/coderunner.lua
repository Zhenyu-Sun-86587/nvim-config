local is_windows = vim.fn.has("win32") == 1
local suffix = is_windows and ".exe" or ""
local c_compiler = vim.fn.has("macunix") == 1 and "clang" or "gcc"
local cpp_compiler = vim.fn.has("macunix") == 1 and "clang++" or "g++"

return {
  {
    "CRAG666/code_runner.nvim",
    cmd = { "RunCode", "RunFile", "RunProject", "RunClose" },
    keys = {
      { "<leader>r", "<cmd>RunCode<cr>", desc = "Run Code" },
      { "<leader>rf", "<cmd>RunFile<cr>", desc = "Run File" },
      { "<leader>rp", "<cmd>RunProject<cr>", desc = "Run Project" },
      { "<leader>rc", "<cmd>RunClose<cr>", desc = "Run Close" },
    },
    opts = {
      mode = "float",
      float = {
        border = "rounded",
        height = 0.8,
        width = 0.8,
        x = 0.5,
        y = 0.5,
        border_hl = "FloatBorder",
        float_hl = "Normal",
        blend = 0,
      },
      filetype = {
        python = is_windows and "python -u" or "python3 -u",
        typescript = "deno run",
        javascript = "node",
        c = {
          "cd $dir &&",
          c_compiler .. " $fileName -o $fileNameWithoutExt" .. suffix .. " &&",
          "./$fileNameWithoutExt" .. suffix,
        },
        cpp = {
          "cd $dir &&",
          cpp_compiler .. " $fileName -o $fileNameWithoutExt" .. suffix .. " &&",
          "./$fileNameWithoutExt" .. suffix,
        },
        rust = {
          "cd $dir &&",
          "rustc $fileName -o $fileNameWithoutExt" .. suffix .. " &&",
          "./$fileNameWithoutExt" .. suffix,
        },
      },
    },
  },
}
