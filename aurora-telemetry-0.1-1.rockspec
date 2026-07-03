package = "aurora-telemetry"
version = "0.1-1"
source = {
  url = "git+https://github.com/thurley1/lua-testbed-aurora"
}
description = {
  summary = "Aurora telemetry pipeline testbed",
  license = "MIT"
}
dependencies = {
  "lua >= 5.1"
}
test_dependencies = {
  "busted >= 2.0"
}
build = {
  type = "builtin",
  modules = {
    ["src.transform"] = "src/transform.lua",
    ["src.model"] = "src/model.lua",
    ["src.regressor"] = "src/regressor.lua",
    ["src.ingest"] = "src/ingest.lua",
    ["src.pipeline"] = "src/pipeline.lua"
  }
}
