# State

State is a reusable Luau utility for Roblox experiences, distributed as a Roblox model (`.rbxm`).

## Installation

1. Download [`State.rbxm`](./State.rbxm).
2. Open Roblox Studio and insert the model into your experience.
3. Place the State module somewhere accessible to the scripts that need it.
4. Require the module from your code.

```lua
local State = require(path.to.State)
```

Replace `path.to.State` with the actual location of the inserted ModuleScript.

## Package contents

| File | Description |
|---|---|
| `State.rbxm` | Roblox model containing the State implementation. |

## Compatibility

- Built for Roblox Studio and Luau.
- Distributed as a `.rbxm` model.
- Intended to be required from a server or client script according to the needs of your experience.

## API reference

The current implementation is stored inside the binary Roblox model. To avoid documenting method names or behavior inaccurately, this page does not invent constructor or method signatures.

## License

MIT. See the repository's [LICENSE](../../LICENSE).
