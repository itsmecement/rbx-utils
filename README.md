# rbx-utils

A collection of reusable Luau utilities and modules for Roblox Studio development.

## Modules

| Module | Description | Wally package | Realm
|---|---|---|---|
| [Load](modules/load/) | Loads ModuleScripts, runs a selected method, and reports failures. | `itsmecement/load` | shared
| [State](modules/state/) | A reusable state utility for Roblox experiences. | `itsmecement/state` | shared
| [Relocate](modules/relocate/) | Relocates tagged server modules while preserving their original require paths. | `itsmecement/relocate` | server

## Installation
 
Each module is available as an independent Wally package. Add the package(s) you need to your project's `wally.toml`, then run:

```sh
wally install
```

## Author

Developed by [itsmecement](https://github.com/itsmecement).