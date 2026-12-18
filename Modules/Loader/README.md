# Loader

A lightweight Luau module loader for Roblox experiences. Loader processes a list of `ModuleScript` instances, requires each module, invokes a selected lifecycle method, and returns a report of the results.

Designed for projects that use consistent module lifecycle conventions, including Single Script Architecture (SSA).

## Features

- **Batch loading** — Process a collection of ModuleScripts in one call.
- **Lifecycle methods** — Choose the method to invoke, such as `Init` or `Start`.
- **Timeout protection** — Apply a time limit to both `require()` and lifecycle calls.
- **Backup detection** — Skip modules whose names end with the configured backup extension.
- **Result reporting** — Separate loaded, failed, and skipped backup modules.
- **Verbose mode** — Optionally print successful loading messages.

## Installation

### Wally

Add Loader to your project's `wally.toml`:

```toml
[dependencies]
Loader = "itsmecement/loader@1.0.0"
```

Then install dependencies:

```sh
wally install
```

Map the package's `src` directory in your Rojo project. For example:

```json
{
  "name": "Game",
  "tree": {
    "$className": "DataModel",
    "ReplicatedStorage": {
      "$className": "ReplicatedStorage",
      "Packages": {
        "$path": "Packages"
      }
    }
  }
}
```

The exact package path depends on how your project maps Wally's installed packages.

### Manual

Download [`src/init.luau`](./src/init.luau) and insert it into Roblox Studio as a `ModuleScript`.

## Usage

Every module passed to Loader must return a table containing the lifecycle method you want to invoke.

Example module:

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

Load modules and run their `Init` method:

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

Run the next lifecycle stage only for modules that passed the previous stage:

```lua
local startResult = Loader.Load(result.Loaded, "Start", true)
```

## API

### `Loader.Load(modules, method, verboseMode?)`

Requires each module, checks its returned value, and invokes the requested method.

| Parameter | Type | Description |
|---|---|---|
| `modules` | `{ModuleScript}` | Modules to process. |
| `method` | `string` | Name of the function to call on each module's returned table. |
| `verboseMode` | `boolean?` | Enables successful-load messages when true. |

The function returns:

| Field | Type | Description |
|---|---|---|
| `Loaded` | `{ModuleScript}` | Modules whose require and lifecycle method completed successfully. |
| `Failed` | `{ModuleScript}` | Modules that failed to require, returned a non-table, lacked the requested method, errored, or timed out. |
| `Backup` | `{ModuleScript}` | Modules skipped because their names end with the configured backup extension. |

## Configuration

The following settings are defined near the top of `src/init.luau`:

| Setting | Default | Description |
|---|---:|---|
| `Timeout` | `4` | Time limit in seconds for both `require()` and the lifecycle method. |
| `BackupExtension` | `".bak"` | Suffix used to identify backup modules. |

Edit these values in the module source to change the defaults.

## Behavior and limitations

- The requested lifecycle method is called without arguments.
- A module must return a table.
- A missing or non-function lifecycle method is treated as a failure.
- Backup modules are skipped and are not required.
- Modules are processed sequentially.

## License

MIT. See the repository's [LICENSE](../../LICENSE).
