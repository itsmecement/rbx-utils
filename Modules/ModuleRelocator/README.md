# ModuleRelocator

**ModuleRelocator** relocates tagged server `ModuleScript` instances to a server-only location while leaving placeholder modules behind. This preserves existing `require()` paths.

Designed for **Single Script Architecture (SSA)**, ModuleRelocator allows server and client modules to share a unified project structure without requiring separate folder hierarchies solely for replication purposes.

## Features

- **Module relocation** — Moves actual `ModuleScript` instances to a server-only container.
- **Placeholder preservation** — Keeps modules at their original locations to preserve existing module paths.
- **Configurable targeting** — Identifies modules using a configurable `CollectionService` tag.
- **Configurable destination** — Lets you choose where relocated modules are stored.
- **Unified architecture** — Organizes server and client modules under a shared hierarchy.

## Installation

### Wally

Add the package to your project's `wally.toml`:

```toml
[server-dependencies]
ModuleRelocator = "itsmecement/module-relocator@1.0.0"
```

Install dependencies:

```sh
wally install
```

The package entry point is provided by `src/init.rbxm`. The package is marked as server-realm and should only be required by server-side code.

### Manual

Download [`src/init.rbxm`](./src/init.rbxm) and insert it into your experience. Configure the relocation tag and destination as needed.

## Usage

Require ModuleRelocator from your server-side entry point and execute it before your loader or other systems begin requiring modules that will be relocated.

### Default configuration

```lua
local ModuleRelocator = require(path.to.ModuleRelocator)

ModuleRelocator:Relocate()
```

### Custom configuration

```lua
ModuleRelocator:Relocate({
    tag = "ServerModule",
    parent = game:GetService("ServerStorage"),
})
```

| Option | Default | Description |
|---|---|---|
| `tag` | `"ServerModule"` | The `CollectionService` tag used to identify modules for relocation. |
| `parent` | `ServerStorage` | The destination container for relocated modules. |

## Important Notes

### Initialization order

ModuleRelocator must run **before initialization**. Execute it before your loader or any other system requires modules that are expected to be relocated.

### `script.Parent` references

Relocation changes the actual module's parent, which may affect code that relies on `script.Parent`.

If a module needs to reference its original parent, add an `ObjectValue` inside the module and set its `Value` to the original parent before relocation.

### Security considerations

Keep sensitive logic and authority on the server, and validate client requests independently. A placeholder is not a security boundary by itself.

## Compatibility

- Designed for Roblox experiences using Single Script Architecture.
- Intended to run on the server.
- Must execute before dependent initialization code.

## Author

**Cement** — [Roblox](https://www.roblox.com/) · [Discord](https://discord.com/)

## License

See the repository's [`LICENSE`](../../LICENSE) file for licensing terms.
