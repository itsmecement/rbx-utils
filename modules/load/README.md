# Load

A lightweight Luau module loader that requires modules, runs a selected method, and reports the results.

## Installation

Add Load to your project's `wally.toml`:

```toml
[dependencies]
Load = "itsmecement/load@1.0.0"
```

Then run:

```sh
wally install
```

## Usage

Each module must return a table containing the method you want to run.

```luau
local Load = require(path.to.Load)

local init = Load(workspace.Modules:GetChildren(), "init", true)
local start = Load(init.loaded, "start", true)

print("Loaded:", #start.loaded)
print("Failed:", #init.failed + #start.failed)
```

## Configuration

Edit the `SETTINGS` constant in `src/init.luau`:

| Setting | Default | Description |
| --- | --- | --- |
| `timeout` | `4` | Maximum time in seconds for requiring a module and running its method. |
| `ignoredExtensions` | `{".bak", ".config"}` | Module name suffixes to skip. |

## Results

Load returns two arrays:

- `loaded`: modules whose require and method call succeeded.
- `failed`: modules that errored, returned an invalid value, lacked the method, or timed out.

Timed-out module threads continue running in the background; Luau does not provide a way to cancel a running `require()` thread.
