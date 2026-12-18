# Loader

A lightweight Luau module loader for Roblox experiences. Loader requires a list of `ModuleScript` instances, runs a selected lifecycle method on each module, and reports which modules loaded, failed, or were skipped as backups.

It is designed for projects that organize their code around shared module conventions, including Single Script Architecture (SSA).

## Features

- **Batch loading** — Load a collection of `ModuleScript` instances with one call.
- **Lifecycle methods** — Choose which method to invoke, such as `Init` or `Start`.
- **Timeout protection** — A module that takes too long to require or execute is marked as failed.
- **Backup detection** — Modules ending in `.bak` are skipped and returned separately.
- **Result reporting** — Receive separate `Loaded`, `Failed`, and `Backup` arrays.
- **Optional verbose output** — Enable per-module progress messages.

## Installation

### Roblox Studio

1. Download [`Loader.luau`](./Loader.luau).
2. Insert it into your experience as a `ModuleScript`.
3. Require it from your bootstrap script.

### Wally

Add Loader to your project's `wally.toml`:

```toml
[dependencies]
Loader = "itsmecement/loader@1.0.0"
```

Then run:

```sh
wally install
```

## Usage

Each module passed to Loader must return a table containing the lifecycle method you want to call.

For example, a module might look like this:

```lua
local Module = {}

function Module.Init()
    print("Initialized")
end

function Module.Start()
    print("Started")
end

return Module
```

Load all modules in a folder and run their `Init` method:

```lua
local Loader = require(path.to.Loader)

local result = Loader.Load(
    workspace.Modules:GetChildren(),
    "Init",
    true
)

print("Loaded:", result.Loaded)
print("Failed:", result.Failed)
print("Backups:", result.Backup)
```

You can then pass the successfully loaded modules to another lifecycle pass:

```lua
local startResult = Loader.Load(result.Loaded, "Start", true)
```

Passing `result.Loaded` means modules that failed during the previous pass are not retried automatically.

## API

### `Loader.Load(modules, method, verboseMode?)`

Loads each module in the supplied array and invokes the requested method.

| Parameter | Type | Description |
|---|---|---|
| `modules` | `{ModuleScript}` | ModuleScripts to process. |
| `method` | `string` | Name of the function to call on each module's returned table. |
| `verboseMode` | `boolean?` | When true, prints successful loading messages. |

Returns a table containing:

| Field | Type | Description |
|---|---|---|
| `Loaded` | `{ModuleScript}` | Modules whose require and lifecycle method both completed successfully. |
| `Failed` | `{ModuleScript}` | Modules that failed to require, returned a non-table value, lacked the requested method, errored, or timed out. |
| `Backup` | `{ModuleScript}` | Modules skipped because their names end with the configured backup extension. |

## Configuration

The current defaults are defined near the top of `Loader.luau`:

| Setting | Default | Description |
|---|---:|---|
| `Timeout` | `4` | Maximum time in seconds for both `require()` and the lifecycle method. |
| `BackupExtension` | `".bak"` | Name suffix used to identify backup modules. |

Change these values in the module source if your project needs different behavior.

## Notes

- The requested lifecycle method is called without arguments.
- A module must return a table.
- A missing lifecycle method is treated as a failure.
- Timed-out work is cancelled by Loader.
- Backup modules are skipped; they are not required.

## License

MIT. See the repository's [LICENSE](../../LICENSE).
