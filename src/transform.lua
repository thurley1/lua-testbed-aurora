--- Normalizes raw telemetry values before they reach the model.
local Transform = {}
Transform.__index = Transform

function Transform.new(scale)
  local self = setmetatable({}, Transform)
  self.scale = scale or 1.0
  return self
end

--- Drops nils, clips outliers, and rescales the rest.
function Transform:normalize(values)
  local result = {}
  for _, v in ipairs(values) do
    if v == nil then
      -- skip missing readings
    elseif v > 1000 or v < -1000 then
      result[#result + 1] = 0
    else
      result[#result + 1] = v * self.scale
    end
  end
  return result
end

-- Dot form: a stateless helper (static).
function Transform.clip(value, low, high)
  if value < low then
    return low
  end
  if value > high then
    return high
  end
  return value
end

return Transform
