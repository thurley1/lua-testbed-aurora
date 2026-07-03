# Aurora Telemetry — Lua Testbed

A small Lua module tree used as a parsed fixture for StormBoard's Lua structural parser
(Spec 180): module tables with dot/colon methods, `setmetatable`/`__index` inheritance,
`require` edges, top-level functions, and a busted spec.

- `src/transform.lua` — module table with a branchy method + a dot-form (static) helper
- `src/model.lua` — `BaseModel` table with a `new` constructor
- `src/regressor.lua` — `Regressor` inheriting `BaseModel` via `setmetatable`/`__index`
- `src/ingest.lua` — top-level functions only (synthetic module type)
- `src/pipeline.lua` — requires transform/model/regressor (Import edges)
- `spec/transform_spec.lua` — busted `describe`/`it` with `assert.*`

Not part of `StormBoard.slnx` — consumed by `LuaTestbedIntegrationTests`.
