# State

A reusable state utility for Roblox experiences, distributed as a Roblox model (`.rbxm`).

State is intended to provide a consistent object-based way to work with values that change over time, rather than managing related state logic independently throughout a project.

## Installation

1. Download [`State.rbxm`](./State.rbxm).
2. Open Roblox Studio and insert the model into your experience.
3. Place the module somewhere accessible to the scripts that need it.
4. Require the module from your code.

```lua
local State = require(path.to.State)
```

## Package contents

| File | Description |
|---|---|
| `State.rbxm` | Roblox model containing the State module. |

## Compatibility

- Designed for Roblox Studio and Luau.
- Distributed as a `.rbxm` model.
- The module should be required from the location where you insert it.

## API

The implementation is currently distributed inside the binary Roblox model. This page intentionally avoids guessing constructor or method signatures; those should match the actual module source.

## License

MIT. See the repository's [LICENSE](../../LICENSE).
