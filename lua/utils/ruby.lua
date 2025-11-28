local M = {}

M.root_markers = {
  "bin/rails",
  "Gemfile",
  "Gemfile.lock",
  "config/application.rb",
  ".ruby-version",
  ".git",
}

local function find_root(path)
  local target = path or vim.api.nvim_buf_get_name(0)
  if target == "" then
    target = vim.loop.cwd()
  end
  local root_file = vim.fs.find(M.root_markers, { path = target, upward = true })[1]
  if root_file then
    return vim.fs.dirname(root_file)
  end
end

function M.project_root(path)
  return find_root(path)
end

local function bin_path(root, executable)
  if not root then
    return nil
  end
  local candidate = table.concat({ root, "bin", executable }, "/")
  if vim.fn.executable(candidate) == 1 then
    return candidate
  end
end

local function has_bundle(root)
  if not root then
    return false
  end
  return vim.fn.filereadable(root .. "/Gemfile") == 1 and vim.fn.executable("bundle") == 1
end

---Return the executable that should be used for a given Ruby command.
---@param path? string
---@param executable string
function M.command_for(path, executable)
  local root = find_root(path)
  local bin = bin_path(root, executable)
  if bin then
    return bin
  end
  if has_bundle(root) then
    return "bundle"
  end
  return executable
end

---Return the default arguments that should prefix a Ruby command.
---@param path? string
---@param executable string
function M.args_for(path, executable)
  local root = find_root(path)
  local bin = bin_path(root, executable)
  if bin then
    return {}
  end
  if has_bundle(root) then
    return { "exec", executable }
  end
  return {}
end

---Return command and args (plus optional extras) for running a Ruby exe.
---@param path? string
---@param executable string
---@param extra_args? string[]
---@return string, string[]
function M.cmd_and_args(path, executable, extra_args)
  local command = M.command_for(path, executable)
  local args = vim.deepcopy(M.args_for(path, executable))
  if extra_args and #extra_args > 0 then
    vim.list_extend(args, extra_args)
  end
  return command, args
end

function M.has_binstub(path, executable)
  return bin_path(find_root(path), executable) ~= nil
end

function M.has_bundle(path)
  return has_bundle(find_root(path))
end

---Build a POSIX shell snippet that prefers binstubs/bundle exec and falls back to the plain command.
---@param executable string
---@param extra_args? string[]
---@return string
function M.shell_wrapper(executable, extra_args)
  local args = ""
  if extra_args and #extra_args > 0 then
    local parts = {}
    for _, arg in ipairs(extra_args) do
      table.insert(parts, vim.fn.shellescape(arg))
    end
    args = " " .. table.concat(parts, " ")
  end
  local segments = {
    string.format("if [ -x ./bin/%s ]; then ./bin/%s%s;", executable, executable, args),
    string.format("elif [ -f Gemfile ] && command -v bundle >/dev/null 2>&1; then bundle exec %s%s;", executable, args),
    string.format("else %s%s;", executable, args),
    "fi",
  }
  return table.concat(segments, " ")
end

return M
