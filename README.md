# rbx-utils

A collection of reusable Luau utilities and modules for Roblox Studio development.

## Modules

| Module | Description | Wally package |
|---|---|---|
| [Loadr](Modules/Loadr/) | Loads ModuleScripts, runs a selected method, and reports failures. | `itsmecement/loadr` |
| [State](Modules/State/) | A reusable state utility for Roblox experiences. | `itsmecement/state` |
| [ModuleRelocator](Modules/ModuleRelocator/) | Relocates tagged server modules while preserving their original require paths. | `itsmecement/module-relocator` |

## Wally

Each module directory is an independent Wally package. Change into the desired module directory and publish it:

```sh
cd Modules/Loadr
wally login
wally publish
```

Package versions are immutable; increment the version in `wally.toml` for subsequent releases.

## Manual installation

Each module's README contains manual installation instructions.

## Author

Developed by [itsmecement](https://github.com/itsmecement).
