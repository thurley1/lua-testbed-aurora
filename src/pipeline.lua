local Transform = require("src.transform")
local Regressor = require("src.regressor")
local ingest = require("src.ingest")

--- Wires ingest → transform → model into one run.
local Pipeline = {}
Pipeline.__index = Pipeline

function Pipeline.new()
  local self = setmetatable({}, Pipeline)
  self.transform = Transform.new(0.5)
  self.model = Regressor.new(0.1)
  return self
end

function Pipeline:run(text)
  local rows = ingest.split_lines(text)
  local values = {}
  for _, line in ipairs(rows) do
    local parsed = ingest.parse_row(line)
    if #parsed > 0 and type(parsed[1]) == "number" then
      values[#values + 1] = parsed[1]
    end
  end
  local normalized = self.transform:normalize(values)
  return self.model:fit(normalized)
end

return Pipeline
