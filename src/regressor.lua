local BaseModel = require("src.model")

--- Linear regressor inheriting BaseModel via the __index chain.
local Regressor = setmetatable({}, { __index = BaseModel })
Regressor.__index = Regressor

function Regressor.new(rate)
  local self = BaseModel.new("regressor")
  self.rate = rate
  return setmetatable(self, Regressor)
end

function Regressor:fit(frame)
  local best = nil
  for epoch = 1, 10 do
    local score = self.rate * epoch
    if best == nil or score > best then
      best = score
    end
  end
  self.trained = true
  return best
end

return Regressor
