local DEFAULT_REPO_DIR = (os.getenv("HOME") or "") .. "/dotfiles-v2"

local M = {}

function M.repo_dir(args)
  return args.dir or DEFAULT_REPO_DIR
end

local function command_error(r)
  local text = r.stderr ~= "" and r.stderr or r.stdout
  if r.timed_out then
    return text ~= "" and ("timed out: " .. text) or "timed out"
  end
  if text ~= "" then return text end
  return "exited with status " .. tostring(r.code)
end

function M.exec(argv, dir, timeout)
  local r, err = rex.exec(argv, { cwd = dir, timeout = timeout })
  if r == nil then error(err, 0) end
  if not r.ok then error(command_error(r), 0) end
  local result = { output = r.stdout }
  if r.stderr ~= "" then result.stderr = r.stderr end
  return result
end

return M
