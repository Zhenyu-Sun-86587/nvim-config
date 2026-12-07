local is_windows = vim.fn.has("win32") == 1
local separator = is_windows and ";" or ":"

local function add_tool_directory(executable, directory)
  if vim.fn.executable(executable) == 0 and vim.fn.isdirectory(directory) == 1 then
    vim.env.PATH = directory .. separator .. (vim.env.PATH or "")
  end
end

if is_windows then
  add_tool_directory("rg", "C:/Users/SZY/AppData/Local/Programs/Cindy/resources/tools/ripgrep")
  local fd_executables =
    vim.fn.glob(vim.fn.expand("$LOCALAPPDATA/Microsoft/WinGet/Packages/sharkdp.fd_*/fd-*/fd.exe"), false, true)
  if #fd_executables > 0 then
    add_tool_directory("fd", vim.fn.fnamemodify(fd_executables[1], ":h"))
  end
elseif vim.fn.has("macunix") == 1 then
  -- Also work when Neovim is launched outside a login shell.
  add_tool_directory("brew", "/opt/homebrew/bin")
  add_tool_directory("brew", "/usr/local/bin")
  add_tool_directory("rg", "/opt/homebrew/bin")
  add_tool_directory("fd", "/opt/homebrew/bin")
end
