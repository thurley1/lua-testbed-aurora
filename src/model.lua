--- Base class for all telemetry models (metatable-OOP idiom).
local BaseModel = {}
BaseModel.__index = BaseModel

function BaseModel.new(name)
  local self = setmetatable({}, BaseModel)
  self.name = name
  self.trained = false
  return self
end

function BaseModel:describe()
  return self.name
end

return BaseModel
