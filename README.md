# rbx-utils

A collection of reusable Luau utilities and modules for Roblox Studio development.

## Modules

| Module | Description | Wally package |
|---|---|---|
| [Load](modules/load/) | Loads ModuleScripts, runs a selected method, and reports failures. | `itsmecement/load` |
| [State](modules/state/) | A reusable state utility for Roblox experiences. | `itsmecement/state` |
| [Relocate](modules/relocate/) | Relocates tagged server modules while preserving their original require paths. | `itsmecement/relocate` |

## Installation

Each module is available as an independent Wally package. Add the package(s) you need to your project's `wally.toml`:

```toml
[dependencies]
Load = "itsmecement/load@1.1.0"
State = "itsmecement/state@1.0.0"

[server-dependencies]
Relocate = "itsmecement/relocate@1.0.0"
```

Remove any dependencies you do not need, then run:

```sh
wally install
```

## Manual installation

Each module's README contains manual installation instructions.

## Author

Developed by [itsmecement](https://github.com/itsmecement).
