# rbx-utils

A collection of reusable Luau utilities and modules for Roblox Studio development.

## Modules

| Module | Description | Wally package |
|---|---|---|
| [Load](modules/load/) | Loads ModuleScripts, runs a selected method, and reports failures. | `itsmecement/load` |
| [State](modules/state/) | A reusable state utility for Roblox experiences. | `itsmecement/state` |
| [Relocate](modules/relocate/) | Relocates tagged server modules while preserving their original require paths. | `itsmecement/relocate` |

## Wally

Each module directory is an independent Wally package. Change into the desired module directory and publish it:

```sh
cd modules/load
wally login
wally publish
```

Package versions are immutable; increment the version in `wally.toml` for subsequent releases.

## Manual installation

Each module's README contains manual installation instructions.

## Author

Developed by [itsmecement](https://github.com/itsmecement).
