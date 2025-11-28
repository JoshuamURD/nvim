local M = {}

-- Always use solid backgrounds
function M.toggle()
  print("Transparency has been disabled - using solid backgrounds")
end

-- Function to check current state
function M.is_enabled()
  return false
end

return M