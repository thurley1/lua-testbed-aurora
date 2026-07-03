--- Top-level functions only — surfaces as a synthetic module type.

local function split_lines(text)
  local lines = {}
  for line in text:gmatch("[^\r\n]+") do
    lines[#lines + 1] = line
  end
  return lines
end

function detect_format(path)
  if path:match("%.csv$") then
    return "csv"
  elseif path:match("%.json$") then
    return "json"
  end
  return "unknown"
end

local parse_row = function(line)
  local row = {}
  for field in line:gmatch("[^,]+") do
    row[#row + 1] = tonumber(field) or field
  end
  return row
end

return { split_lines = split_lines, detect_format = detect_format, parse_row = parse_row }
