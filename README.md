# rbx-utils

A collection of reusable Luau utilities and modules for Roblox Studio development.

## Modules

| Module | Description | Wally package |
|---|---|---|
| [Loader](Modules/Loader/) | A lightweight module loader with lifecycle methods, timeouts, and execution reports. | `itsmecement/loader` |
| [State](Modules/State/) | A reusable state utility for Roblox experiences. | `itsmecement/state` |
| [ModuleRelocator](Modules/ModuleRelocator/) | Relocates tagged server modules while preserving their original require paths. | `itsmecement/module-relocator` |

## Wally

Each module directory is an independent Wally package. Change into the desired module directory and publish it:

```sh
cd Modules/Loader
wally login
wally package --list
wally publish
```

Repeat for `Modules/State` and `Modules/ModuleRelocator`.

The `itsmecement` scope must be claimed by the GitHub account used to authenticate with Wally before publishing. The first successful publish can claim an unclaimed scope when the account name matches the scope. Package versions are immutable; increment the version in `wally.toml` for subsequent releases.

## Manual installation

Each module's README contains manual installation instructions.

## Author

Developed by [itsmecement](https://github.com/itsmecement).
